# Rencana Implementasi: Soal Praktikum Remedial Desktop C# WinForms Kelas XII & Integrasi Portal Lab

**Status:** Selesai Diimplementasikan  
**Tanggal:** 2026-11-30  
**Workspace:** `E:\My Drive\NITIP\be_good_teacher`

---

## 1. Tujuan & Ruang Lingkup

### Tujuan
1. Menyusun paket soal resmi **Remedial Praktikum Pemrograman Desktop (C# Windows Forms)** untuk **Kelas XII RPL / PPLG** guna menindaklanjuti hasil evaluasi pada [DAFTAR_NILAI_PRAKTIKUM_1_DESKTOP_XII.md](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/DAFTAR_NILAI_PRAKTIKUM_1_DESKTOP_XII.md) (15 dari 17 siswa remedial, rata-rata 47,00) dan melengkapi sesi remedial pada [DRAFT_NILAI_RAPOT_RPL_GANJIL_2026_2027.md](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/DRAFT_NILAI_RAPOT_RPL_GANJIL_2026_2027.md) (Sumatif 3 / TP 3).
2. Mengintegrasikan naskah soal dan berkas SQL dummy ke dalam aplikasi **Portal Lab Classroom** (`praktikum/`) melalui katalog terpusat [soal_catalog.php](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/src/config/soal_catalog.php) agar otomatis tersinkronisasi ke tabel `soal` (`db_lab_praktikum`).

### Ruang Lingkup Pekerjaan
1. Membuat berkas SQL data dummy `praktikum/xii/remedial/DESKTOP_CSHARP/database_resep.sql` (`db_apotek_remedial_desktop`, tabel `tb_resep`).
2. Membuat naskah soal Markdown `praktikum/xii/remedial/DESKTOP_CSHARP/SOAL_REMEDIAL_DESKTOP_XII.md` (alokasi waktu 90 menit, target KKM 75, rubrik 100 poin, panduan anti-typo koneksi & sintaks C#-MySQL, serta panduan lengkap cara inisialisasi, `commit`, dan `push` ke GitHub melalui Terminal).
3. Mendaftarkan entri paket soal baru (`id = 16`) ke [praktikum/src/config/soal_catalog.php](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/src/config/soal_catalog.php) dengan `'is_active' => 0` (diaktifkan guru lewat Kontrol Sesi).
4. Memverifikasi sintaks PHP (`php -l`), uji skrip SQL pada MariaDB/MySQL (jika layanan aktif), serta memicu/memverifikasi sinkronisasi katalog soal.

---

## 2. Kebutuhan Sistem & Dependensi

- **Lingkungan Praktikum Siswa:** Visual Studio (Windows Forms App .NET Framework / .NET C#), paket `MySql.Data` (`MySql.Data.MySqlClient`), MySQL/MariaDB XAMPP (`127.0.0.1:3306`), serta akun GitHub Public untuk pengumpulan (`github_link`).
- **Lingkungan Portal Lab:** PHP + MariaDB/MySQL (`db_lab_praktikum`), dengan mekanisme auto-sync pada [database.php](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/src/config/database.php) dan parser Markdown `parseSimpleMarkdown()` pada [view_soal.php](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/src/views/view_soal.php).
- **Acuan Kompetensi & Penilaian:**
  - KKM: **75 / 100**, Alokasi Waktu: **90 Menit**.
  - Menargetkan perbaikan akar masalah siswa pada Praktikum 1 (error *connection string*, lupa `.Text` saat membandingkan input, typo kueri SQL `FROM`/nama kolom, parameter `@`, logika `MySqlDataReader`, dan proyek gagal compile).

---

## 3. Rancangan Teknis / Arsitektur & Struktur Berkas

### A. Struktur Berkas Baru & yang Dimodifikasi
```text
praktikum/
├── src/
│   └── config/
│       └── soal_catalog.php                       # [MODIFY] Tambah entri id = 16
└── xii/
    └── remedial/
        └── DESKTOP_CSHARP/
            ├── database_resep.sql                 # [NEW] Skema db_apotek_remedial_desktop & 5 data dummy
            └── SOAL_REMEDIAL_DESKTOP_XII.md       # [NEW] Naskah soal remedial Desktop C# XII
```

### B. Desain Studi Kasus & Skema Database Soal Remedial
- **Studi Kasus:** Sistem Antrean Resep & Penyerahan Obat — "Apotek FarmaMedika"
- **Nama Solusi Proyek Siswa:** `REMEDIAL_DESKTOP_XII_NIS_NAMA`
- **Ruang Lingkup Disederhanakan (Fokus 90 Menit):**
  - Menggunakan **1 Form Utama** (`FormResep`) **tanpa** Register, Login, proteksi multi-form, maupun fitur Edit/Update agar siswa dapat fokus menuntaskan integrasi MySQL (`SELECT`, `INSERT`, `DELETE`) dan validasi input C# WinForms dengan benar.
- **Database:** `db_apotek_remedial_desktop` | **Tabel Tunggal:** `tb_resep`
  - `id_resep` (`INT AUTO_INCREMENT PRIMARY KEY`)
  - `kode_resep` (`VARCHAR(20) NOT NULL UNIQUE`)
  - `nama_pasien` (`VARCHAR(100) NOT NULL`)
  - `nama_obat` (`VARCHAR(100) NOT NULL`)
  - `jumlah` (`INT NOT NULL`)
  - `total_harga` (`INT NOT NULL`)
  - `status_ambil` (`ENUM('Menunggu', 'Sudah Diambil') NOT NULL DEFAULT 'Menunggu'`)
  - `created_at` (`TIMESTAMP DEFAULT CURRENT_TIMESTAMP`)
- **Data Dummy Awal (5 Baris):**
  - 3 data berstatus `'Menunggu'` (`RSP-001`, `RSP-003`, `RSP-005`) dan 2 data berstatus `'Sudah Diambil'` (`RSP-002`, `RSP-004`).

### C. Spesifikasi Fitur & Rubrik Penilaian (Total 100 Poin)
1. **Koneksi MySQL, Tampil Data (`DataGridView`), & Ringkasan Otomatis (30 Poin):**
   - Menampilkan seluruh isi `tb_resep` saat form dibuka melalui `ExecuteReader()` dan menandai baris berstatus `'Menunggu'` dengan warna latar berbeda (`Color.LightYellow`).
   - Menampilkan 2 label ringkasan otomatis: **Total Resep** dan **Total Nilai Transaksi (Rp)**.
2. **Tambah Data Resep & Validasi Input (35 Poin):**
   - Validasi seluruh kolom wajib diisi memakai `string.IsNullOrWhiteSpace(...Text)`.
   - Validasi numerik `jumlah > 0` dan `total_harga > 0` (`int.TryParse`).
   - Validasi keunikan `kode_resep` agar tidak duplikat.
   - `INSERT` berparameter (`@kode`, `@pasien`, `@obat`, `@jumlah`, `@harga`) dengan `status_ambil` default `'Menunggu'`, lalu `Clear()` input dan muat ulang `DataGridView`.
3. **Hapus Data Resep Terpilih (20 Poin):**
   - Pemilihan baris via `CellClick` (`if (e.RowIndex >= 0)`), peringatan jika belum ada baris dipilih, dialog konfirmasi `Yes/No`, dan `DELETE FROM tb_resep WHERE id_resep = @id`.
4. **Pencarian Data & Disiplin Git (15 Poin):**
   - Filter pencarian sederhana berdasarkan `nama_pasien` atau `kode_resep` (`LIKE @keyword`) serta minimal 3 commit berkala ke repositori GitHub Public.

### D. Panduan Cara Commit & Push Melalui Terminal (Di dalam Naskah Soal)
Menyertakan bagian khusus pada `SOAL_REMEDIAL_DESKTOP_XII.md` yang memandu siswa langkah demi langkah menggunakan Terminal (CMD / PowerShell / Terminal Visual Studio / Git Bash) dari folder proyek:
1. **Persiapan Identitas & Inisialisasi Repo Pertama Kali:**
   - `git config --global user.name "Nama Siswa"` & `git config --global user.email "email@siswa.com"`
   - `git init`, `git branch -M main`, dan `git remote add origin https://github.com/username/REMEDIAL_DESKTOP_XII_NIS_NAMA.git`
2. **Alur Kerja Commit & Push Berkala (Setiap 30 Menit):**
   - Mengecek status berkas (`git status`), menambahkan seluruh perubahan (`git add .`), membuat commit bermakna (`git commit -m "..."`), dan mengunggah ke GitHub (`git push -u origin main` pada push pertama, lalu `git push` pada sesi berikutnya).
3. **Jadwal 3 Tahap Commit (Menit 0–30, 30–60, 60–90)** serta langkah cepat penanganan jika `remote` salah atau `push` ditolak (`git remote -v`, `git pull origin main --rebase`).

### E. Rancangan Entri `soal_catalog.php`
| Kolom | Nilai |
| :--- | :--- |
| `id` | `16` |
| `judul` | `'Remedial - Desktop C# WinForms: Antrean Resep Obat (CRUD Sederhana)'` |
| `tingkat` | `'XII'` |
| `kategori` | `'Desktop (C#)'` |
| `sesi` | `'Remedial'` |
| `file_soal_path` | `'xii/remedial/DESKTOP_CSHARP/SOAL_REMEDIAL_DESKTOP_XII.md'` |
| `file_sql_path` | `'xii/remedial/DESKTOP_CSHARP/database_resep.sql'` |
| `tipe_pengumpulan` | `'github_link'` |
| `is_active` | `0` |

---

## 4. Tahapan Eksekusi Bertahap

- [x] **Fase 1:** Membuat berkas SQL dummy `praktikum/xii/remedial/DESKTOP_CSHARP/database_resep.sql`.
- [x] **Fase 2:** Menyusun naskah soal lengkap `praktikum/xii/remedial/DESKTOP_CSHARP/SOAL_REMEDIAL_DESKTOP_XII.md` sesuai format parser `parseSimpleMarkdown()` pada `view_soal.php`.
- [x] **Fase 3:** Menambahkan entri `id = 16` ke [praktikum/src/config/soal_catalog.php](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/src/config/soal_catalog.php).
- [x] **Fase 4:** Menjalankan pemeriksaan sintaks (`php -l`), uji skrip SQL & sinkronisasi database (bila MySQL lokal aktif), serta memverifikasi kelengkapan berkas.

---

## 5. Analisis Risiko & Mitigasi

| Risiko | Dampak | Mitigasi |
| :--- | :--- | :--- |
| Soal terlalu panjang atau kompleks untuk siswa remedial | Siswa gagal selesai dalam 90 menit | Sederhanakan menjadi 1 form (`FormResep`) tanpa Register, Login, dan Edit, serta sertakan panduan pengingat sintaks koneksi & parameter SQL. |
| Kesalahan rendering tabel/heading pada `view_soal.php` | Tampilan naskah soal di Portal Lab berantakan | Gunakan maksimal heading `###`, pemisah tabel `| :---`, tanpa HTML mentah, dan hindari nilai sel tabel tunggal `"0"` karena perilaku `array_filter()` di `parseSimpleMarkdown()`. |
| Status `is_active` soal lama berubah saat auto-sync | Sesi ujian lain yang aktif terganggu | Menggunakan mekanisme `syncSoalCatalog()` pada `database.php` yang tidak menimpa `is_active` baris lama, dan menyetel `'is_active' => 0` untuk entri baru `id = 16`. |
