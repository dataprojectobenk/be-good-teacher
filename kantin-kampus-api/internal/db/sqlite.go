package db

import (
	"database/sql"
	"fmt"
	"io/fs"
	"log"
	"os"
	"path/filepath"
	"time"

	"golang.org/x/crypto/bcrypt"
	_ "modernc.org/sqlite"

	"kantin-kampus-api/assets"
	"kantin-kampus-api/internal/config"
)

// OpenAndMigrate memeriksa keberadaan database & foto dummy, membuatnya otomatis jika belum ada, lalu menjalankan migrasi & seeding.
func OpenAndMigrate(cfg config.Config) (*sql.DB, error) {
	if err := os.MkdirAll(filepath.Dir(cfg.DBPath), 0o755); err != nil {
		return nil, fmt.Errorf("gagal menyiapkan direktori database: %w", err)
	}

	if _, err := os.Stat(cfg.DBPath); os.IsNotExist(err) {
		log.Printf("[DB] Database belum ditemukan, membuat otomatis: %s", cfg.DBPath)
	} else if err == nil {
		log.Printf("[DB] Menggunakan database yang sudah ada: %s", cfg.DBPath)
	}

	if err := EnsureDummyPhotos(cfg.UploadDir); err != nil {
		return nil, err
	}

	conn, err := sql.Open("sqlite", cfg.DBPath)
	if err != nil {
		return nil, fmt.Errorf("gagal membuka sqlite: %w", err)
	}

	// SQLite aman dengan maksimal 1 koneksi tulis konkuren untuk mencegah SQLITE_BUSY.
	conn.SetMaxOpenConns(1)

	if err := conn.Ping(); err != nil {
		_ = conn.Close()
		return nil, fmt.Errorf("gagal ping sqlite: %w", err)
	}

	pragmas := []string{
		"PRAGMA foreign_keys = ON;",
		"PRAGMA journal_mode = WAL;",
	}
	for _, p := range pragmas {
		if _, err := conn.Exec(p); err != nil {
			_ = conn.Close()
			return nil, fmt.Errorf("gagal menjalankan pragma %q: %w", p, err)
		}
	}

	if err := migrate(conn); err != nil {
		_ = conn.Close()
		return nil, err
	}

	if err := seedInitialData(conn, cfg); err != nil {
		_ = conn.Close()
		return nil, err
	}

	return conn, nil
}

// EnsureDummyPhotos memeriksa folder uploads dan menyalin foto menu dummy bawaan jika belum ada.
func EnsureDummyPhotos(uploadDir string) error {
	if err := os.MkdirAll(uploadDir, 0o755); err != nil {
		return fmt.Errorf("gagal membuat folder uploads: %w", err)
	}
	entries, err := fs.ReadDir(assets.DummyPhotos, "dummy_photos")
	if err != nil {
		return fmt.Errorf("gagal membaca foto dummy embedded: %w", err)
	}
	copied := 0
	for _, entry := range entries {
		if entry.IsDir() {
			continue
		}
		target := filepath.Join(uploadDir, entry.Name())
		if _, err := os.Stat(target); err == nil {
			continue
		}
		data, err := fs.ReadFile(assets.DummyPhotos, "dummy_photos/"+entry.Name())
		if err != nil {
			return fmt.Errorf("gagal membaca asset %s: %w", entry.Name(), err)
		}
		if err := os.WriteFile(target, data, 0o644); err != nil {
			return fmt.Errorf("gagal menulis foto dummy %s: %w", target, err)
		}
		copied++
	}
	if copied > 0 {
		log.Printf("[ASSETS] %d foto menu dummy disiapkan di: %s", copied, uploadDir)
	}
	return nil
}

func migrate(conn *sql.DB) error {
	schema := `
	CREATE TABLE IF NOT EXISTS users (
		id INTEGER PRIMARY KEY AUTOINCREMENT,
		nama TEXT NOT NULL,
		email TEXT NOT NULL UNIQUE,
		password_hash TEXT NOT NULL,
		role TEXT NOT NULL DEFAULT 'mahasiswa',
		created_at TEXT NOT NULL
	);

	CREATE TABLE IF NOT EXISTS tokens (
		token TEXT PRIMARY KEY,
		user_id INTEGER NOT NULL,
		expires_at TEXT NOT NULL,
		created_at TEXT NOT NULL,
		FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
	);

	CREATE TABLE IF NOT EXISTS menus (
		id INTEGER PRIMARY KEY AUTOINCREMENT,
		nama TEXT NOT NULL,
		harga INTEGER NOT NULL,
		kategori TEXT NOT NULL DEFAULT 'Makanan',
		deskripsi TEXT NOT NULL DEFAULT '',
		foto_url TEXT NOT NULL DEFAULT '',
		tersedia INTEGER NOT NULL DEFAULT 1,
		created_at TEXT NOT NULL,
		updated_at TEXT NOT NULL
	);

	CREATE TABLE IF NOT EXISTS orders (
		id INTEGER PRIMARY KEY AUTOINCREMENT,
		user_id INTEGER NOT NULL,
		nama_pemesan TEXT NOT NULL,
		nomor_meja INTEGER NOT NULL,
		catatan TEXT NOT NULL DEFAULT '',
		items_json TEXT NOT NULL,
		total_harga INTEGER NOT NULL,
		status TEXT NOT NULL DEFAULT 'diproses',
		created_at TEXT NOT NULL,
		FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
	);
	`
	if _, err := conn.Exec(schema); err != nil {
		return fmt.Errorf("gagal migrasi tabel sqlite: %w", err)
	}
	return ensureColumn(conn, "menus", "foto_url", "TEXT NOT NULL DEFAULT ''")
}

func ensureColumn(conn *sql.DB, table, col, definition string) error {
	rows, err := conn.Query(fmt.Sprintf("PRAGMA table_info(%s)", table))
	if err != nil {
		return err
	}
	defer rows.Close()

	for rows.Next() {
		var cid int
		var name, ctype string
		var notnull, pk int
		var dflt sql.NullString
		if err := rows.Scan(&cid, &name, &ctype, &notnull, &dflt, &pk); err != nil {
			return err
		}
		if name == col {
			return nil
		}
	}
	_, err = conn.Exec(fmt.Sprintf("ALTER TABLE %s ADD COLUMN %s %s", table, col, definition))
	return err
}

func seedInitialData(conn *sql.DB, cfg config.Config) error {
	now := time.Now().UTC().Format(time.RFC3339)

	var userCount int
	if err := conn.QueryRow("SELECT COUNT(*) FROM users").Scan(&userCount); err != nil {
		return fmt.Errorf("gagal cek tabel users: %w", err)
	}
	if userCount == 0 {
		hash, err := bcrypt.GenerateFromPassword([]byte(cfg.SeedPass), bcrypt.DefaultCost)
		if err != nil {
			return fmt.Errorf("gagal hash password demo: %w", err)
		}
		_, err = conn.Exec(
			`INSERT INTO users (nama, email, password_hash, role, created_at) VALUES (?, ?, ?, 'mahasiswa', ?)`,
			cfg.SeedName, cfg.SeedEmail, string(hash), now,
		)
		if err != nil {
			return fmt.Errorf("gagal seed user demo: %w", err)
		}
		log.Printf("[SEED] Akun demo dibuat otomatis: %s", cfg.SeedEmail)
	}

	var menuCount int
	if err := conn.QueryRow("SELECT COUNT(*) FROM menus").Scan(&menuCount); err != nil {
		return fmt.Errorf("gagal cek tabel menus: %w", err)
	}
	if menuCount == 0 {
		seedMenus := []struct {
			nama, kategori, deskripsi, fotoURL string
			harga                              int
			tersedia                           int
		}{
			{"Nasi Goreng Spesial", "Makanan", "Nasi goreng dengan telur mata sapi dan suwiran ayam", "/uploads/nasi-goreng.png", 15000, 1},
			{"Mie Ayam Bakso", "Makanan", "Mie kenyal dengan topping ayam kecap dan 2 butir bakso", "/uploads/mie-ayam.png", 14000, 1},
			{"Ayam Geprek Sambal Matah", "Makanan", "Ayam goreng krispi dengan sambal matah segar", "/uploads/ayam-geprek.png", 18000, 1},
			{"Soto Ayam Lamongan", "Makanan", "Kuah kuning hangat lengkap dengan koya dan nasi", "/uploads/soto-ayam.png", 15000, 1},
			{"Es Teh Manis", "Minuman", "Teh melati seduh segar dengan es batu", "/uploads/es-teh.png", 5000, 1},
			{"Kopi Susu Gula Aren", "Minuman", "Espresso dengan susu segar dan gula aren", "/uploads/kopi-susu.png", 12000, 0},
		}
		for _, m := range seedMenus {
			_, err := conn.Exec(
				`INSERT INTO menus (nama, harga, kategori, deskripsi, foto_url, tersedia, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?)`,
				m.nama, m.harga, m.kategori, m.deskripsi, m.fotoURL, m.tersedia, now, now,
			)
			if err != nil {
				return fmt.Errorf("gagal seed menu %q: %w", m.nama, err)
			}
		}
		log.Printf("[SEED] %d data menu dummy beserta foto dibuat otomatis", len(seedMenus))
	}

	return nil
}
