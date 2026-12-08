# Rencana Pembuatan Paket Soal Remedial Kedua (Remedial Lanjutan) — Kelas XII PPLG

**Tanggal:** 2026-12-08  
**Status:** Selesai Diimplementasikan  

---

## 1. Tujuan & Ruang Lingkup
Menyusun paket soal **Remedial 2 (Remedial Lanjutan)** untuk **Kelas XII RPL / PPLG** pada 3 mata pelajaran praktikum yang memiliki peserta remedial lanjutan (sesuai `REKAP_SISWA_REMEDIAL_BELUM_TUNTAS_XI_XII.md`):
1. **Basis Data (MySQL / MariaDB)** — 16 siswa
2. **Pemrograman Web (Laravel)** — 7 siswa
3. **Pemrograman Desktop (C# WinForms / PBGTM)** — 15 siswa

Setiap paket soal dirancang dengan studi kasus baru agar tidak duplikat dengan Remedial 1 (*Pustaka Cendekia* & *Apotek FarmaMedika*) maupun Praktikum 1–2 (*Nusantara Cargo* & *Apotek*), namun tetap menjaga ruang lingkup 90 menit dan target ketuntasan KKM 75.

---

## 2. Kebutuhan Sistem & Dependensi
- **Portal Lab (`C:\xampp\htdocs`)**:
  - Katalog soal otomatis (`src/config/soal_catalog.php`) dengan `tingkat => 'XII'` dan `sesi => 'Remedial 2'`.
  - Penomoran ID berlanjut dari katalog saat ini (terakhir ID `18`): menggunakan ID `19`, `20`, `21`, dengan `is_active => 0` agar guru dapat mengaktifkannya via menu **Kontrol Sesi Ujian**.
- **Starter Pack Laravel**: Tetap menggunakan `xii/base_app.zip` yang sudah tersedia di portal.
- **Database MySQL / MariaDB (`127.0.0.1:3306`)**:
  - Sinkronisasi tabel `soal` pada `db_lab_praktikum` secara otomatis oleh `src/config/database.php` saat katalog diperbarui.
  - Uji lint PHP (`php -l`) pada `src/config/soal_catalog.php` dan uji eksekusi skrip `.sql` dummy ke MySQL lokal untuk memastikan bebas error sintaks.

---

## 3. Rancangan Teknis / Arsitektur & Struktur Berkas

### A. Struktur Direktori Baru (`xii/remedial-2/`)
1. **Basis Data (`xii/remedial-2/DATABASE/`)**
   - `SOAL_REMEDIAL_2_DATABASE_XII.md`
   - **Studi Kasus:** Sistem Layanan & Servis *"Bengkel Maju Motor"* (`db_bengkel_remedial2`).
   - **Materi & Struktur:**
     - Bagian A (40 Poin): DDL 3 tabel (`tb_pelanggan`, `tb_mekanik`, `tb_servis`) lengkap dengan `FOREIGN KEY ... ON UPDATE CASCADE ON DELETE RESTRICT`.
     - Bagian B (25 Poin): `INSERT` data dummy berurutan (master -> transaksi).
     - Bagian C (35 Poin): 4 tugas DML & query dasar (`UPDATE`, `DELETE`, `SELECT ... WHERE ... ORDER BY`, dan `GROUP BY` agregasi).
   - **Pengumpulan:** `file_sql` (`REMEDIAL2_DB_XII_NIS_NAMA.sql`).

2. **Web Laravel (`xii/remedial-2/WEB_LARAVEL/`)**
   - `SOAL_REMEDIAL_2_WEB_LARAVEL_XII.md`
   - `database_paket.sql`
   - `raw_html/index.blade.php` & `raw_html/tambah.blade.php`
   - **Studi Kasus:** Buku Antrean Pengiriman Paket *"Ekspedisi KilatExpress"* (`db_ekspedisi_remedial2`, tabel tunggal `tb_paket`).
   - **Materi & Struktur:** Routing dasar (`/`, `/paket`, `/paket/tambah`, `/paket/simpan`, `/paket/hapus/{id}`), Model Eloquent (`Paket` dengan `$table = 'tb_paket'` dan `$primaryKey = 'id_paket'`), Controller (`PaketController`), tampil tabel + 2 kartu ringkasan, tambah data dengan validasi dasar (`required`, `numeric|min:1`), status default `'Diproses'`, hapus dengan konfirmasi, serta panduan 3 commit GitHub.
   - **Pengumpulan:** `github_link`.

3. **Desktop C# WinForms (`xii/remedial-2/DESKTOP_CSHARP/`)**
   - `SOAL_REMEDIAL_2_DESKTOP_XII.md`
   - `database_laundry.sql`
   - **Studi Kasus:** Sistem Antrean Cucian *"Laundry BersihKilat"* (`db_laundry_remedial2`, tabel tunggal `tb_order_laundry`).
   - **Materi & Struktur:** 1 Form (`FormLaundry`), koneksi `MySql.Data`, tampil data `DataGridView` + pewarnaan baris `'Proses'` (`Color.LightYellow`), 2 label ringkasan otomatis (`lblTotalOrder`, `lblTotalPendapatan`), tambah data + validasi field kosong/angka `> 0`/duplikat `kode_order` (`MySqlException` 1062), hapus baris terpilih (`CellClick` + konfirmasi `YesNo`), pencarian `LIKE` + Reset, dan panduan GitHub via Terminal.
   - **Pengumpulan:** `github_link`.

### B. Pembaruan Katalog (`src/config/soal_catalog.php`)
Menambahkan 3 entri baru untuk Kelas XII dengan `sesi => 'Remedial 2'`:
- `id => 19`: `Remedial 2 - Basis Data SQL: DDL, Foreign Key & DML Bengkel Maju Motor` (`file_sql`)
- `id => 20`: `Remedial 2 - Web Laravel: Buku Antrean Pengiriman Paket (CRUD Sederhana)` (`github_link`)
- `id => 21`: `Remedial 2 - Desktop C# WinForms: Antrean Order Laundry (CRUD Sederhana)` (`github_link`)

---

## 4. Tahapan Eksekusi Bertahap (Checklist)
- [x] **Fase 1:** Membuat struktur folder `xii/remedial-2/` beserta skrip SQL awal (`database_paket.sql`, `database_laundry.sql`) dan template Blade mentah (`raw_html/index.blade.php`, `raw_html/tambah.blade.php`).
- [x] **Fase 2:** Menyusun 3 dokumen lembar soal lengkap (`SOAL_REMEDIAL_2_DATABASE_XII.md`, `SOAL_REMEDIAL_2_WEB_LARAVEL_XII.md`, `SOAL_REMEDIAL_2_DESKTOP_XII.md`) termasuk panduan anti-typo, pembagian waktu 90 menit, dan rubrik penilaian 100 poin.
- [x] **Fase 3:** Mendaftarkan 3 soal baru ke `src/config/soal_catalog.php` (`id` 19, 20, 21; `sesi => 'Remedial 2'`; `is_active => 0`).
- [x] **Fase 4:** Verifikasi teknis (`php -l` pada `soal_catalog.php`, sinkronisasi & pengecekan tabel `soal` di `db_lab_praktikum`, pengujian skrip `.sql` di MySQL, dan sinkronisasi `fetch-praktikum` ke Google Drive jika diminta/sesuai alur).

---

## 5. Analisis Risiko & Mitigasi
| Risiko | Dampak | Mitigasi |
| :--- | :--- | :--- |
| Format tabel Markdown di soal tidak dirender sempurna oleh `parseSimpleMarkdown` di `view_soal.php` | Sel bernilai `0` terhapus atau kolom bergeser | Hindari sel bernilai string `'0'` sendirian (gunakan `0 baris` atau format teks aman), dan uji pratinjau/cek struktur Markdown sesuai parser portal. |
| Bentrok nama database dengan Remedial 1 atau Praktikum 1–2 di komputer lab siswa | Data dummy tertimpa atau error struktur tabel | Gunakan nama database & tabel yang benar-benar baru (`db_bengkel_remedial2`, `db_ekspedisi_remedial2`, `db_laundry_remedial2`). |
| Error sintaks SQL atau PHP pada katalog soal | Portal lab gagal memuat atau sync DB gagal | Jalankan `php -l`, uji eksekusi `.sql` via `mysql.exe`, dan cek jumlah baris `db_lab_praktikum.soal` (harus menjadi 21 baris). |
