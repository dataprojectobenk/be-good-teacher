<?php
// praktikum/src/config/soal_catalog.php
// ============================================================================
// KONFIGURASI KATALOG SOAL PRAKTIKUM (AUTO-SYNC LINTAS KOMPUTER)
// ============================================================================
// Setiap kali Anda menambahkan atau mengubah item soal di file ini, sistem
// akan mendeteksi perubahan secara otomatis ketika aplikasi dibuka (di server
// lokal maupun di komputer lain) dan menyinkronkannya ke tabel `soal`.
//
// Panduan Menambah Soal Baru:
// 1. Salin blok array di bawah dan tempel di akhir daftar (sebelum tanda `];`).
// 2. Isi 'id' dengan angka urut berikutnya (misal 15, 16, dst.) atau kosongkan
//    key 'id' (sistem akan mencocokkan otomatis berdasarkan 'file_soal_path').
// 3. Pastikan 'file_soal_path' (dan 'file_sql_path' jika ada) sesuai lokasi
//    berkas relatif terhadap folder `praktikum/`.
// 4. Atur 'is_active' => 1 jika ingin langsung aktif saat pertama kali masuk
//    ke database baru, atau 0 agar diaktifkan manual lewat menu Kontrol Sesi.
//    (Untuk soal yang sudah ada di DB, status `is_active` lokal guru tidak
//    akan tertimpa oleh proses sinkronisasi otomatis.)
// ============================================================================

return [
    // === KELAS XI ===
    [
        'id' => 1,
        'judul' => 'Praktikum 1 - Web PHP: Autentikasi Member & Proteksi Dashboard',
        'tingkat' => 'XI',
        'kategori' => 'Web (PHP)',
        'sesi' => 'Praktikum 1',
        'file_soal_path' => 'xi/praktikum-1/WEB_PHP/SOAL_PRAKTIKUM_1_WEB.md',
        'file_sql_path' => 'xi/praktikum-1/WEB_PHP/database_pelanggan.sql',
        'tipe_pengumpulan' => 'github_link',
        'is_active' => 1,
    ],
    [
        'id' => 2,
        'judul' => 'Praktikum 1 - Desktop C# WinForms: Registrasi & Login Petugas Loket',
        'tingkat' => 'XI',
        'kategori' => 'Desktop (C#)',
        'sesi' => 'Praktikum 1',
        'file_soal_path' => 'xi/praktikum-1/DESKTOP_CSHARP/SOAL_PRAKTIKUM_1_DESKTOP.md',
        'file_sql_path' => 'xi/praktikum-1/DESKTOP_CSHARP/database_petugas.sql',
        'tipe_pengumpulan' => 'github_link',
        'is_active' => 1,
    ],
    [
        'id' => 3,
        'judul' => 'Praktikum 1 - Basis Data SQL: DDL, Foreign Key & Insert Rental Mobil',
        'tingkat' => 'XI',
        'kategori' => 'Basis Data',
        'sesi' => 'Praktikum 1',
        'file_soal_path' => 'xi/praktikum-1/DATABASE/SOAL_PRAKTIKUM_1_DATABASE.md',
        'file_sql_path' => null,
        'tipe_pengumpulan' => 'file_sql',
        'is_active' => 1,
    ],
    [
        'id' => 4,
        'judul' => 'Praktikum 2 - Web PHP: Pengelolaan Menu Kafe (CRUD 1 Tabel)',
        'tingkat' => 'XI',
        'kategori' => 'Web (PHP)',
        'sesi' => 'Praktikum 2',
        'file_soal_path' => 'xi/praktikum-2/WEB_PHP/SOAL_PRAKTIKUM_2_WEB.md',
        'file_sql_path' => 'xi/praktikum-2/WEB_PHP/database_menu.sql',
        'tipe_pengumpulan' => 'github_link',
        'is_active' => 0,
    ],
    [
        'id' => 5,
        'judul' => 'Praktikum 2 - Desktop C# WinForms: Pengelolaan Stok Gudang (CRUD 1 Tabel)',
        'tingkat' => 'XI',
        'kategori' => 'Desktop (C#)',
        'sesi' => 'Praktikum 2',
        'file_soal_path' => 'xi/praktikum-2/DESKTOP_CSHARP/SOAL_PRAKTIKUM_2_DESKTOP.md',
        'file_sql_path' => 'xi/praktikum-2/DESKTOP_CSHARP/database_bahan_baku.sql',
        'tipe_pengumpulan' => 'github_link',
        'is_active' => 0,
    ],
    [
        'id' => 6,
        'judul' => 'Praktikum 2 - Basis Data SQL: DML Bersyarat, WHERE Lanjutan & Agregasi',
        'tingkat' => 'XI',
        'kategori' => 'Basis Data',
        'sesi' => 'Praktikum 2',
        'file_soal_path' => 'xi/praktikum-2/DATABASE/SOAL_PRAKTIKUM_2_DATABASE.md',
        'file_sql_path' => 'xi/praktikum-2/DATABASE/skema_awal_praktikum_2.sql',
        'tipe_pengumpulan' => 'file_sql',
        'is_active' => 0,
    ],
    [
        'id' => 15,
        'judul' => 'Remedial - Basis Data SQL: DDL, Foreign Key & DML Puncak Adventure',
        'tingkat' => 'XI',
        'kategori' => 'Basis Data',
        'sesi' => 'Remedial',
        'file_soal_path' => 'xi/remedial/DATABASE/SOAL_REMEDIAL_DATABASE_XI.md',
        'file_sql_path' => null,
        'tipe_pengumpulan' => 'file_sql',
        'is_active' => 0,
    ],

    // === KELAS XII ===
    [
        'id' => 7,
        'judul' => 'Praktikum 1 - Web Laravel: Autentikasi Pasien & Proteksi Route',
        'tingkat' => 'XII',
        'kategori' => 'Web (Laravel)',
        'sesi' => 'Praktikum 1',
        'file_soal_path' => 'xii/praktikum-1/WEB_LARAVEL/SOAL_PRAKTIKUM_1_LARAVEL_XII.md',
        'file_sql_path' => 'xii/praktikum-1/WEB_LARAVEL/database_pasien.sql',
        'tipe_pengumpulan' => 'github_link',
        'is_active' => 1,
    ],
    [
        'id' => 8,
        'judul' => 'Praktikum 1 - Desktop C# WinForms: Registrasi & Login Petugas Apotek',
        'tingkat' => 'XII',
        'kategori' => 'Desktop (C#)',
        'sesi' => 'Praktikum 1',
        'file_soal_path' => 'xii/praktikum-1/DESKTOP_CSHARP/SOAL_PRAKTIKUM_1_DESKTOP_XII.md',
        'file_sql_path' => 'xii/praktikum-1/DESKTOP_CSHARP/database_apoteker.sql',
        'tipe_pengumpulan' => 'github_link',
        'is_active' => 1,
    ],
    [
        'id' => 9,
        'judul' => 'Praktikum 1 - Basis Data SQL: DDL, Foreign Key & Insert Nusantara Cargo',
        'tingkat' => 'XII',
        'kategori' => 'Basis Data',
        'sesi' => 'Praktikum 1',
        'file_soal_path' => 'xii/praktikum-1/DATABASE/SOAL_PRAKTIKUM_1_DATABASE_XII.md',
        'file_sql_path' => null,
        'tipe_pengumpulan' => 'file_sql',
        'is_active' => 1,
    ],
    [
        'id' => 10,
        'judul' => 'Praktikum 2 - Web Laravel: Pengelolaan Katalog Obat (CRUD 1 Tabel)',
        'tingkat' => 'XII',
        'kategori' => 'Web (Laravel)',
        'sesi' => 'Praktikum 2',
        'file_soal_path' => 'xii/praktikum-2/WEB_LARAVEL/SOAL_PRAKTIKUM_2_LARAVEL_XII.md',
        'file_sql_path' => 'xii/praktikum-2/WEB_LARAVEL/database_obat.sql',
        'tipe_pengumpulan' => 'github_link',
        'is_active' => 0,
    ],
    [
        'id' => 11,
        'judul' => 'Praktikum 2 - Desktop C# WinForms: Pengelolaan Stok Suplemen & Alkes (CRUD 1 Tabel)',
        'tingkat' => 'XII',
        'kategori' => 'Desktop (C#)',
        'sesi' => 'Praktikum 2',
        'file_soal_path' => 'xii/praktikum-2/DESKTOP_CSHARP/SOAL_PRAKTIKUM_2_DESKTOP_XII.md',
        'file_sql_path' => 'xii/praktikum-2/DESKTOP_CSHARP/database_suplemen.sql',
        'tipe_pengumpulan' => 'github_link',
        'is_active' => 0,
    ],
    [
        'id' => 12,
        'judul' => 'Praktikum 2 - Basis Data SQL: DML Bersyarat, WHERE Lanjutan & Agregasi Kargo',
        'tingkat' => 'XII',
        'kategori' => 'Basis Data',
        'sesi' => 'Praktikum 2',
        'file_soal_path' => 'xii/praktikum-2/DATABASE/SOAL_PRAKTIKUM_2_DATABASE_XII.md',
        'file_sql_path' => 'xii/praktikum-2/DATABASE/skema_awal_praktikum_2_xii.sql',
        'tipe_pengumpulan' => 'file_sql',
        'is_active' => 0,
    ],
    [
        'id' => 13,
        'judul' => 'Remedial - Web Laravel: Buku Antrean Kunjungan Pasien (CRUD Sederhana)',
        'tingkat' => 'XII',
        'kategori' => 'Web (Laravel)',
        'sesi' => 'Remedial',
        'file_soal_path' => 'xii/remedial/WEB_LARAVEL/SOAL_REMEDIAL_WEB_LARAVEL_XII.md',
        'file_sql_path' => 'xii/remedial/WEB_LARAVEL/database_kunjungan.sql',
        'tipe_pengumpulan' => 'github_link',
        'is_active' => 0,
    ],
    [
        'id' => 14,
        'judul' => 'Remedial - Basis Data SQL: DDL, Foreign Key & DML Perpustakaan Cendekia',
        'tingkat' => 'XII',
        'kategori' => 'Basis Data',
        'sesi' => 'Remedial',
        'file_soal_path' => 'xii/remedial/DATABASE/SOAL_REMEDIAL_DATABASE_XII.md',
        'file_sql_path' => null,
        'tipe_pengumpulan' => 'file_sql',
        'is_active' => 0,
    ],
    [
        'id' => 16,
        'judul' => 'Remedial - Desktop C# WinForms: Antrean Resep Obat (CRUD Sederhana)',
        'tingkat' => 'XII',
        'kategori' => 'Desktop (C#)',
        'sesi' => 'Remedial',
        'file_soal_path' => 'xii/remedial/DESKTOP_CSHARP/SOAL_REMEDIAL_DESKTOP_XII.md',
        'file_sql_path' => 'xii/remedial/DESKTOP_CSHARP/database_resep.sql',
        'tipe_pengumpulan' => 'github_link',
        'is_active' => 0,
    ],
];
