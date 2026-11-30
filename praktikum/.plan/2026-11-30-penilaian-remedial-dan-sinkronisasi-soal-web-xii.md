# RENCANA EKSEKUSI: PUBLIKASI NILAI REMEDIAL WEB XII & SINKRONISASI KATALOG SOAL UNTUK REMEDIAL SUSULAN

**Tanggal:** 30 November 2026  
**Status:** Selesai Diimplementasikan  
**Target Sistem:** Portal Lab Classroom Praktikum RPL (`C:\xampp\htdocs`) & Basis Data `db_lab_praktikum`

---

## 1. Tujuan & Ruang Lingkup

### Tujuan
1. Mempublikasikan hasil penilaian dan umpan balik teknis (*feedback*) ke basis data Portal Lab (`pengumpulan`) untuk seluruh peserta yang telah mengumpulkan **Remedial Web Laravel Kelas XII** (`soal_id = 13`), disertai arsip rekap nilai formal dalam berkas Markdown.
2. Menyelaraskan definisi paket soal `id = 13` pada [src/config/soal_catalog.php](file:///C:/xampp/htdocs/src/config/soal_catalog.php) dan tabel `soal` agar menunjuk ke naskah soal **Buku Antrean Kunjungan Pasien** ([SOAL_REMEDIAL_WEB_LARAVEL_XII.md](file:///C:/xampp/htdocs/xii/remedial/WEB_LARAVEL/SOAL_REMEDIAL_WEB_LARAVEL_XII.md)) dan skrip SQL [database_kunjungan.sql](file:///C:/xampp/htdocs/xii/remedial/WEB_LARAVEL/database_kunjungan.sql), sehingga siap digunakan untuk pelaksanaan **remedial susulan**.

### Ruang Lingkup Perubahan
1. **Basis Data (`db_lab_praktikum.pengumpulan`):** Memperbarui kolom `nilai` dan `feedback_guru` pada 6 baris pengumpulan `soal_id = 13` (`id` 121–126).
2. **Arsip Dokumentasi Nilai:** Membuat berkas `DAFTAR_NILAI_REMEDIAL_WEB_LARAVEL_XII.md` di root proyek (`C:\xampp\htdocs\`) mengikuti format [DAFTAR_NILAI_PRAKTIKUM_1_WEB_LARAVEL_XII.md](file:///C:/xampp/htdocs/DAFTAR_NILAI_PRAKTIKUM_1_WEB_LARAVEL_XII.md).
3. **Konfigurasi Katalog Soal:** Memperbarui entri `id = 13` pada [src/config/soal_catalog.php](file:///C:/xampp/htdocs/src/config/soal_catalog.php) dan memicu `syncSoalCatalog()` agar tabel `soal` di MySQL otomatis tersinkronisasi.

---

## 2. Kebutuhan Sistem & Dependensi

- **Basis Data MySQL/MariaDB:** `db_lab_praktikum` pada `127.0.0.1:3306`.
- **Berkas Soal & SQL Target:**
  - [xii/remedial/WEB_LARAVEL/SOAL_REMEDIAL_WEB_LARAVEL_XII.md](file:///C:/xampp/htdocs/xii/remedial/WEB_LARAVEL/SOAL_REMEDIAL_WEB_LARAVEL_XII.md) *(sudah tersedia)*
  - [xii/remedial/WEB_LARAVEL/database_kunjungan.sql](file:///C:/xampp/htdocs/xii/remedial/WEB_LARAVEL/database_kunjungan.sql) *(sudah tersedia)*
- **Berkas Konfigurasi Dimodifikasi:** [src/config/soal_catalog.php](file:///C:/xampp/htdocs/src/config/soal_catalog.php)
- **Berkas Baru:** `DAFTAR_NILAI_REMEDIAL_WEB_LARAVEL_XII.md`

---

## 3. Rancangan Teknis / Arsitektur & Struktur Berkas

### A. Pembaruan Nilai & Feedback (`pengumpulan` untuk `soal_id = 13`)
| ID Pengumpulan | NIS | Nama Siswa | Nilai | Ringkasan Umpan Balik Guru |
| :---: | :---: | :--- | :---: | :--- |
| `125` | `242507009` | Fida Fatah kabalhu | `58` | Belum tuntas KKM (58/75). Disiplin Git baik (4 commit), rute & controller sudah dibuat. Perbaiki typo `no_telpon` -> `no_telepon` di Model & Controller, hapus validasi `'status' => 'required'`, tampilkan data dinamis di `@foreach` `index.blade.php` & kartu ringkasan, serta tampilkan `@if ($errors->any())`. |
| `126` | `3080277728` | Ryanza Aulia Pratama | `55` | Belum tuntas KKM (55/75). Form `tambah.blade.php` & method `store()`/`destroy()` sudah baik, namun nama method di `web.php` tidak cocok (`index`/`tambah`/`simpan`/`hapus` vs `index1`/`create`/`store`/`destroy`), parameter `/kunjungan/hapus/(id)` salah sintaks (gunakan `{id}`), `index.blade.php` tidak ada (`index1.blade.php` tertimpa form tambah), dan baru 1 commit. |
| `122` | `3093595948` | ARYA PANCA NAGARA | `45` | Belum tuntas KKM (45/75). Perbaiki typo `no_telpon` di Model, ubah rute hapus dari `GET` ke `POST`, lengkapi method `tambah`/`simpan`/`hapus` di controller, perbaiki `@foreach ($Kunjungan as ka)` di `index.blade.php`, dan periksa konfigurasi Git user PC (`PennNotfound`). |
| `124` | `0081980338` | Muhamad Rafael | `40` | Belum tuntas KKM (40/75). Query di `index1()` sudah ada, namun method `tambah`/`simpan`/`hapus` kosong, `@foreach ( )` di `index1.blade.php` error sintaks, `@csrf` di `tambah.blade.php` berada di luar `<form>`, dan baru 1 commit. |
| `121` | `0096879959` | aldiansyah | `27` | Belum tuntas KKM (27/75). Model `Kunjungan` masih kosong, rute `/kunjungan/tambah` memiliki spasi pada nama method, rute simpan/hapus belum ada, `KunjunganControllerr` hanya berisi `index()`, serta terdapat error Blade (`@foreach` tanpa `@endforeach` di `tambah.blade.php` dan `@endforeach` di luar `</tbody>`). |
| `123` | `0085361615` | Siti Aminah | `27` | Belum tuntas KKM (27/75). Perbaiki typo `tanggal_pengunjung` di Model, samakan nama method di `web.php` dan controller, perbaiki sintaks `$request->validate(...)`, perbaiki `@foreach ( as )` di `index.blade.php`, dan lakukan commit bertahap. |

*(Catatan: **Tita** (`00094478877`) dicatat sebagai **Belum Mengumpulkan** pada `DAFTAR_NILAI_REMEDIAL_WEB_LARAVEL_XII.md` untuk mengikuti remedial susulan.)*

### B. Pembaruan Katalog Soal (`src/config/soal_catalog.php` — `id = 13`)
```php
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
```
* Nilai `is_active` tetap `0` (kontrol aktivasi saat remedial susulan dibuka dilakukan guru melalui menu **Kontrol Sesi** di Portal Lab).
* Karena hash berkas [src/config/soal_catalog.php](file:///C:/xampp/htdocs/src/config/soal_catalog.php) berubah, fungsi `syncSoalCatalog(PDO $pdo)` di [src/config/database.php](file:///C:/xampp/htdocs/src/config/database.php) akan memperbarui baris `id = 13` pada tabel `soal` tanpa menimpa status `is_active` lokal.

### C. Berkas Rekap Nilai (`DAFTAR_NILAI_REMEDIAL_WEB_LARAVEL_XII.md`)
Memuat:
1. Metadata sesi remedial & rubrik penilaian (100 poin, KKM 75).
2. Statistik hasil remedial tahap 1 (7 peserta wajib remedial, 6 mengumpulkan, 1 belum mengumpulkan, 0 tuntas KKM).
3. Tabel rekapitulasi nilai per siswa beserta tautan GitHub.
4. Analisis detail & umpan balik teknis per siswa serta catatan persiapan remedial susulan.

---

## 4. Tahapan Eksekusi Bertahap

- [x] **Fase 1:** Memperbarui entri `id = 13` di [src/config/soal_catalog.php](file:///C:/xampp/htdocs/src/config/soal_catalog.php) dan menjalankan pemeriksaan sintaks PHP (`php -l`) serta sinkronisasi katalog ke tabel `soal` MySQL.
- [x] **Fase 2:** Memperbarui kolom `nilai` dan `feedback_guru` pada tabel `pengumpulan` (`id` 121–126) di basis data `db_lab_praktikum` secara transaksional.
- [x] **Fase 3:** Menyusun berkas rekapitulasi nilai `DAFTAR_NILAI_REMEDIAL_WEB_LARAVEL_XII.md` di root proyek `C:\xampp\htdocs\`.
- [x] **Fase 4:** Memverifikasi hasil sinkronisasi tabel `soal` (`id = 13`), isi nilai & feedback pada `pengumpulan`, serta keterbacaan berkas `.md` dan `.sql` terkait, lalu menandai seluruh fase selesai.

---

## 5. Analisis Risiko & Mitigasi

| Risiko | Dampak | Mitigasi |
| :--- | :--- | :--- |
| Saat remedial susulan, siswa yang sudah pernah dinilai mengirim ulang (*update*) ke `soal_id = 13` | Logika `UPDATE pengumpulan` di `index.php` memperbarui `waktu_kirim` & `jawaban_konten`, tetapi tidak me-reset kolom `nilai` lama | Guru memantau kolom `waktu_kirim` pada halaman Monitoring Pengumpulan (`filter_soal=13`) setelah sesi susulan agar pengumpulan baru dievaluasi ulang. |
| Siswa mengakses soal susulan sebelum jadwal ujian dibuka | Kebingungan atau pengerjaan di luar pengawasan | `is_active` tetap dipertahankan `0`; guru mengaktifkan saklar soal melalui menu **Kontrol Sesi** hanya saat remedial susulan berlangsung. |
| Inkonsistensi antara `SOAL_REMEDIAL_LARAVEL_XII.md` (*Vitamin*) dan `SOAL_REMEDIAL_WEB_LARAVEL_XII.md` (*Kunjungan*) | Siswa mengunduh skema SQL yang salah | Mengarahkan `file_soal_path` dan `file_sql_path` pada `id = 13` secara konsisten ke `SOAL_REMEDIAL_WEB_LARAVEL_XII.md` dan `database_kunjungan.sql`. |
