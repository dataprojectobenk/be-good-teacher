<?php
// praktikum/src/config/database.php
// Konfigurasi Koneksi Basis Data MySQL (MariaDB) - Lab Classroom Praktikum RPL

function getDatabaseConnection(): PDO {
    static $pdo = null;

    if ($pdo !== null) {
        return $pdo;
    }

    $uploadsDir = __DIR__ . '/../uploads';
    if (!is_dir($uploadsDir)) {
        mkdir($uploadsDir, 0777, true);
    }

    $host = '127.0.0.1';
    $port = '3306';
    $db   = 'db_lab_praktikum';
    $user = 'root';
    $pass = '';
    $charset = 'utf8mb4';

    try {
        // Coba koneksi langsung ke basis data target
        $dsn = "mysql:host={$host};port={$port};dbname={$db};charset={$charset}";
        $options = [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES   => false,
        ];

        try {
            $pdo = new PDO($dsn, $user, $pass, $options);
        } catch (PDOException $e) {
            // Jika basis data belum ada, buat otomatis melalui koneksi server
            $serverDsn = "mysql:host={$host};port={$port};charset={$charset}";
            $serverPdo = new PDO($serverDsn, $user, $pass, $options);
            $serverPdo->exec("CREATE DATABASE IF NOT EXISTS `{$db}` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");
            unset($serverPdo);

            $pdo = new PDO($dsn, $user, $pass, $options);
        }

        initDatabaseTables($pdo);

        return $pdo;
    } catch (PDOException $e) {
        die("Koneksi basis data MySQL gagal: " . htmlspecialchars($e->getMessage()));
    }
}

function initDatabaseTables(PDO $pdo): void {
    static $initialized = false;
    if ($initialized) {
        return;
    }

    // 1. Tabel Pengguna (users)
    $pdo->exec("
        CREATE TABLE IF NOT EXISTS `users` (
            `id` INT AUTO_INCREMENT PRIMARY KEY,
            `nis` VARCHAR(50) NOT NULL UNIQUE,
            `nama` VARCHAR(150) NOT NULL,
            `kelas` VARCHAR(50) NOT NULL,
            `password` VARCHAR(255) NOT NULL,
            `role` ENUM('siswa', 'admin') NOT NULL DEFAULT 'siswa',
            `registered_ip` VARCHAR(50) DEFAULT NULL,
            `registered_hostname` VARCHAR(150) DEFAULT NULL,
            `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
    ");

    // 2. Tabel Soal Praktikum (soal)
    $pdo->exec("
        CREATE TABLE IF NOT EXISTS `soal` (
            `id` INT AUTO_INCREMENT PRIMARY KEY,
            `judul` VARCHAR(255) NOT NULL,
            `tingkat` VARCHAR(10) NOT NULL,
            `kategori` VARCHAR(50) NOT NULL,
            `sesi` VARCHAR(50) NOT NULL,
            `file_soal_path` VARCHAR(255) NOT NULL,
            `file_sql_path` VARCHAR(255) DEFAULT NULL,
            `tipe_pengumpulan` VARCHAR(50) NOT NULL,
            `is_active` TINYINT(1) NOT NULL DEFAULT 0,
            `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
    ");

    // 3. Tabel Pengumpulan Tugas (pengumpulan)
    $pdo->exec("
        CREATE TABLE IF NOT EXISTS `pengumpulan` (
            `id` INT AUTO_INCREMENT PRIMARY KEY,
            `user_id` INT NOT NULL,
            `soal_id` INT NOT NULL,
            `tipe_jawaban` VARCHAR(50) NOT NULL,
            `jawaban_konten` TEXT NOT NULL,
            `catatan_siswa` TEXT DEFAULT NULL,
            `waktu_kirim` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            `client_ip` VARCHAR(50) NOT NULL,
            `client_hostname` VARCHAR(150) NOT NULL,
            `client_pc_user` VARCHAR(150) DEFAULT NULL,
            `user_agent` TEXT DEFAULT NULL,
            `nilai` INT DEFAULT NULL,
            `feedback_guru` TEXT DEFAULT NULL,
            CONSTRAINT `fk_pengumpulan_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
            CONSTRAINT `fk_pengumpulan_soal` FOREIGN KEY (`soal_id`) REFERENCES `soal` (`id`) ON DELETE CASCADE
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
    ");

    // 4. Tabel Metadata Aplikasi (app_meta) untuk melacak auto-sync katalog soal
    $pdo->exec("
        CREATE TABLE IF NOT EXISTS `app_meta` (
            `meta_key` VARCHAR(100) PRIMARY KEY,
            `meta_value` TEXT NOT NULL,
            `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
    ");

    // Seeding Admin Default jika belum ada
    $stmt = $pdo->prepare("SELECT COUNT(*) FROM `users` WHERE `role` = 'admin'");
    $stmt->execute();
    $adminCount = (int)$stmt->fetchColumn();
    $stmt->closeCursor();

    if ($adminCount === 0) {
        $insertAdmin = $pdo->prepare("
            INSERT INTO `users` (`nis`, `nama`, `kelas`, `password`, `role`, `registered_ip`, `registered_hostname`) 
            VALUES (:nis, :nama, :kelas, :password, :role, '127.0.0.1', 'SERVER-LAB')
        ");
        $insertAdmin->execute([
            ':nis' => 'admin',
            ':nama' => 'Guru Penguji Lab',
            ':kelas' => 'Pengajar',
            ':password' => password_hash('admin123', PASSWORD_BCRYPT),
            ':role' => 'admin'
        ]);
        $insertAdmin->closeCursor();
    }

    // Sinkronisasi otomatis katalog soal dari src/config/soal_catalog.php
    syncSoalCatalog($pdo);

    $initialized = true;
}

function getSoalCatalogPath(): string {
    return __DIR__ . '/soal_catalog.php';
}

function getSoalCatalog(): array {
    $catalogPath = getSoalCatalogPath();
    if (!file_exists($catalogPath)) {
        return [];
    }

    $catalog = require $catalogPath;
    return is_array($catalog) ? $catalog : [];
}

function getAppMeta(PDO $pdo, string $key): ?string {
    $stmt = $pdo->prepare("SELECT `meta_value` FROM `app_meta` WHERE `meta_key` = :key LIMIT 1");
    $stmt->execute([':key' => $key]);
    $value = $stmt->fetchColumn();
    $stmt->closeCursor();

    return $value === false ? null : (string)$value;
}

function setAppMeta(PDO $pdo, string $key, string $value): void {
    $stmt = $pdo->prepare("
        INSERT INTO `app_meta` (`meta_key`, `meta_value`)
        VALUES (:key, :value)
        ON DUPLICATE KEY UPDATE `meta_value` = VALUES(`meta_value`)
    ");
    $stmt->execute([
        ':key' => $key,
        ':value' => $value,
    ]);
    $stmt->closeCursor();
}

/**
 * Menyinkronkan daftar soal dari src/config/soal_catalog.php ke tabel `soal`.
 * Berjalan otomatis saat hash berkas konfigurasi berubah atau jumlah soal di DB belum lengkap.
 * Status `is_active` lokal guru pada soal yang sudah ada tetap dipertahankan.
 */
function syncSoalCatalog(PDO $pdo, bool $force = false): array {
    $catalogPath = getSoalCatalogPath();
    if (!file_exists($catalogPath)) {
        return ['synced' => false, 'inserted' => 0, 'updated' => 0, 'total' => 0];
    }

    $catalog = getSoalCatalog();
    $totalCatalog = count($catalog);
    $fileHash = hash_file('sha256', $catalogPath);
    $syncSignature = 'v1:' . ($fileHash !== false ? $fileHash : md5((string)filemtime($catalogPath)));

    $savedSignature = getAppMeta($pdo, 'soal_catalog_hash');
    $stmtCount = $pdo->query("SELECT COUNT(*) FROM `soal`");
    $existingCount = (int)$stmtCount->fetchColumn();
    $stmtCount->closeCursor();

    if (!$force && $savedSignature === $syncSignature && $existingCount >= $totalCatalog) {
        return ['synced' => false, 'inserted' => 0, 'updated' => 0, 'total' => $totalCatalog];
    }

    $stmtFindById = $pdo->prepare("SELECT `id` FROM `soal` WHERE `id` = :id LIMIT 1");
    $stmtFindByPath = $pdo->prepare("SELECT `id` FROM `soal` WHERE `file_soal_path` = :path LIMIT 1");

    $stmtInsertWithId = $pdo->prepare("
        INSERT INTO `soal` (`id`, `judul`, `tingkat`, `kategori`, `sesi`, `file_soal_path`, `file_sql_path`, `tipe_pengumpulan`, `is_active`)
        VALUES (:id, :judul, :tingkat, :kategori, :sesi, :file_soal_path, :file_sql_path, :tipe_pengumpulan, :is_active)
    ");

    $stmtInsertAuto = $pdo->prepare("
        INSERT INTO `soal` (`judul`, `tingkat`, `kategori`, `sesi`, `file_soal_path`, `file_sql_path`, `tipe_pengumpulan`, `is_active`)
        VALUES (:judul, :tingkat, :kategori, :sesi, :file_soal_path, :file_sql_path, :tipe_pengumpulan, :is_active)
    ");

    $stmtUpdateById = $pdo->prepare("
        UPDATE `soal`
        SET `judul` = :judul,
            `tingkat` = :tingkat,
            `kategori` = :kategori,
            `sesi` = :sesi,
            `file_soal_path` = :file_soal_path,
            `file_sql_path` = :file_sql_path,
            `tipe_pengumpulan` = :tipe_pengumpulan
        WHERE `id` = :id
    ");

    $inserted = 0;
    $updated = 0;

    $startedTx = false;
    if (!$pdo->inTransaction()) {
        $pdo->beginTransaction();
        $startedTx = true;
    }

    try {
        foreach ($catalog as $item) {
            if (empty($item['judul']) || empty($item['tingkat']) || empty($item['kategori']) || empty($item['sesi']) || empty($item['file_soal_path']) || empty($item['tipe_pengumpulan'])) {
                continue;
            }

            $payload = [
                ':judul' => (string)$item['judul'],
                ':tingkat' => (string)$item['tingkat'],
                ':kategori' => (string)$item['kategori'],
                ':sesi' => (string)$item['sesi'],
                ':file_soal_path' => (string)$item['file_soal_path'],
                ':file_sql_path' => isset($item['file_sql_path']) && $item['file_sql_path'] !== '' ? (string)$item['file_sql_path'] : null,
                ':tipe_pengumpulan' => (string)$item['tipe_pengumpulan'],
            ];
            $defaultActive = isset($item['is_active']) ? (int)$item['is_active'] : 0;
            $explicitId = isset($item['id']) && (int)$item['id'] > 0 ? (int)$item['id'] : null;

            $targetId = null;
            if ($explicitId !== null) {
                $stmtFindById->execute([':id' => $explicitId]);
                $foundId = $stmtFindById->fetchColumn();
                $stmtFindById->closeCursor();
                if ($foundId !== false) {
                    $targetId = (int)$foundId;
                }
            }

            if ($targetId === null) {
                $stmtFindByPath->execute([':path' => $payload[':file_soal_path']]);
                $foundByPath = $stmtFindByPath->fetchColumn();
                $stmtFindByPath->closeCursor();
                if ($foundByPath !== false) {
                    $targetId = (int)$foundByPath;
                }
            }

            if ($targetId !== null) {
                $stmtUpdateById->execute($payload + [':id' => $targetId]);
                $stmtUpdateById->closeCursor();
                $updated++;
            } elseif ($explicitId !== null) {
                $stmtInsertWithId->execute($payload + [
                    ':id' => $explicitId,
                    ':is_active' => $defaultActive,
                ]);
                $stmtInsertWithId->closeCursor();
                $inserted++;
            } else {
                $stmtInsertAuto->execute($payload + [
                    ':is_active' => $defaultActive,
                ]);
                $stmtInsertAuto->closeCursor();
                $inserted++;
            }
        }

        setAppMeta($pdo, 'soal_catalog_hash', $syncSignature);
        setAppMeta($pdo, 'soal_last_synced_at', date('Y-m-d H:i:s'));

        if ($startedTx && $pdo->inTransaction()) {
            $pdo->commit();
        }
    } catch (Throwable $e) {
        if ($startedTx && $pdo->inTransaction()) {
            $pdo->rollBack();
        }
        throw $e;
    }

    return [
        'synced' => true,
        'inserted' => $inserted,
        'updated' => $updated,
        'total' => $totalCatalog,
    ];
}
