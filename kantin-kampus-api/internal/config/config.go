package config

import (
	"os"
	"path/filepath"
	"time"
)

// Config menyimpan konfigurasi runtime server API latihan siswa.
type Config struct {
	Port      string
	DBPath    string
	UploadDir string
	TokenTTL  time.Duration
	SeedEmail string
	SeedPass  string
	SeedName  string
}

// DefaultConfig mengembalikan konfigurasi standar yang siap dijalankan langsung dari .exe.
func DefaultConfig() Config {
	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}

	// Simpan database SQLite dan folder uploads di samping executable agar mudah ditemukan siswa.
	baseDir := "."
	if exePath, err := os.Executable(); err == nil {
		exeDir := filepath.Dir(exePath)
		if filepath.Base(exeDir) != "exe" && !isGoRunTemp(exeDir) {
			baseDir = exeDir
		}
	}

	return Config{
		Port:      port,
		DBPath:    filepath.Join(baseDir, "kantin_kampus.db"),
		UploadDir: filepath.Join(baseDir, "uploads"),
		TokenTTL:  24 * time.Hour,
		SeedEmail: "mahasiswa@kantinkampus.test",
		SeedPass:  "rahasia123",
		SeedName:  "Mahasiswa Demo",
	}
}

func isGoRunTemp(dir string) bool {
	tempDir := os.TempDir()
	rel, err := filepath.Rel(tempDir, dir)
	if err != nil {
		return false
	}
	return len(rel) > 0 && rel[0] != '.'
}
