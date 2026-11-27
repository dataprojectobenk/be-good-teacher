# Rencana Pembuatan Paket Soal Remedial Praktikum Web Kelas XII (Laravel)

**Tanggal:** 2026-11-25  
**Status Dokumen:** Selesai Diimplementasikan  
**Direktori Kerja:** `E:\My Drive\NITIP\be_good_teacher\praktikum`

---

## 1. Tujuan & Ruang Lingkup

Menyusun paket soal **Remedial Praktikum Pemrograman Web (Laravel) Kelas XII** yang:
1. **Lebih mudah** dibandingkan **Praktikum 1** (Otentikasi Pasien, Regex Password, Cek Status Aktif/Nonaktif, Middleware Guard) dan **Praktikum 2** (CRUD 1 Tabel Penuh + Edit/Prefill Dropdown + Validasi Unique + Diskon 10% + 3 Kartu Akumulasi Valuasi).
2. **Terukur untuk diselesaikan dalam 1,5 jam (90 menit)** oleh siswa peserta remedial.
3. **Konsisten dengan standar Lab Classroom RPL**: menggunakan template `base_app.zip`, studi kasus tematik **"Apotek FarmaMedika"**, lengkap dengan skrip SQL data dummy, template Blade siap salin (`raw_html/`), pedoman pembagian waktu 90 menit, dan ketentuan pengumpulan GitHub.
4. *(Opsional/Terintegrasi)* Mendaftarkan paket soal remedial ke daftar `$soalList` pada `src/config/database.php` agar guru dapat mengaktifkannya langsung melalui menu **Kontrol Sesi Ujian** (`is_active = 0` secara default sampai guru mengaktifkan sesi remedial).

### Perbandingan Tingkat Kesulitan (Praktikum 1 & 2 vs Remedial)

| Aspek Teknis | Praktikum 1 (Web XII) | Praktikum 2 (Web XII) | **Remedial Web XII (Usulan)** |
| :--- | :--- | :--- | :--- |
| **Fokus Materi** | Register, Login, Logout, Middleware Guard | Full CRUD (Index, Tambah, Edit, Hapus) + Rekapitulasi | **Mini-CRUD: Tampil, Tambah, & Hapus (Tanpa Edit & Tanpa Auth)** |
| **Jumlah Halaman Blade** | 3 (`login`, `register`, `dashboard`) | 3 (`index`, `tambah`, `edit`) | **2 (`index.blade.php`, `tambah.blade.php`)** |
| **Primary Key Tabel** | `id_pasien` (perlu override `$primaryKey`) | `id_obat` (perlu override `$primaryKey`) | **`id` (standar default Eloquent Laravel)** |
| **Jumlah Kolom Input** | 5 field + konfirmasi sandi | 7 field (termasuk 3 dropdown + unique kode) | **3 field saja (`nama_vitamin`, `jenis`, `stok`)** |
| **Logika Bisnis & Validasi** | Password min 6 + angka, unik email, cek status Aktif/Nonaktif, hashing | Diskon 10%, badge promo, 3 kartu ringkasan (termasuk total valuasi), unik kode, harga > 0 | **Validasi dasar `required` & `stok` min 1 + 1 kartu total jumlah data** |
| **Alokasi Waktu** | 90 Menit | 90 Menit | **90 Menit (1,5 Jam) dengan panduan bertahap** |

---

## 2. Kebutuhan Sistem & Dependensi

- **Framework:** Starter Pack Laravel (`xii/base_app.zip`).
- **Database:** MySQL / MariaDB localhost (`db_apotek_vitamin`, tabel tunggal `tb_vitamin`).
- **Portal Lab:** PHP 8.x + MySQL `db_lab_praktikum` (`src/config/database.php`) untuk integrasi katalog soal & pengumpulan tautan GitHub.
- **Alat Siswa:** Laragon/XAMPP, Composer/PHP CLI, Browser, Git & Akun GitHub Publik.

---

## 3. Rancangan Teknis, Struktur Berkas & Studi Kasus

### Studi Kasus: Pengelolaan Daftar Vitamin "Apotek FarmaMedika"
- **Database:** `db_apotek_vitamin`
- **Tabel:** `tb_vitamin`
  - `id` (`INT AUTO_INCREMENT PRIMARY KEY`) — standar Laravel agar siswa tidak terkendala error primary key.
  - `nama_vitamin` (`VARCHAR(100) NOT NULL`)
  - `jenis` (`ENUM('Vitamin', 'Mineral', 'Herbal') NOT NULL`)
  - `stok` (`INT NOT NULL`)
  - `created_at`, `updated_at` (`TIMESTAMP`)
- **Data Dummy Awal (4 baris):**
  1. `Vitamin C 500mg Tablet` | `Vitamin` | Stok: `120`
  2. `Zinc 20mg Kaplet` | `Mineral` | Stok: `75`
  3. `Ekstrak Kunyit Curcuma` | `Herbal` | Stok: `40`
  4. `Vitamin D3 1000 IU` | `Vitamin` | Stok: `60`

### Fitur & Alur Aplikasi Siswa (Target 1,5 Jam)
1. **Halaman Daftar Vitamin (`GET /vitamin` → `index.blade.php`)**:
   - Menampilkan seluruh data dari `tb_vitamin` (urutan terbaru di atas) dengan penomoran `$loop->iteration`.
   - Menampilkan 1 kartu ringkasan sederhana: **Total Item Vitamin Terdaftar**.
   - Menampilkan pesan notifikasi sukses (*flash message*) saat tambah/hapus berhasil.
2. **Halaman Tambah Vitamin (`GET /vitamin/tambah` & `POST /vitamin/simpan` → `tambah.blade.php`)**:
   - Formulir 3 input: Nama Vitamin (`text`), Jenis (`select`: Vitamin, Mineral, Herbal), dan Stok (`number`).
   - Validasi sederhana: semua field wajib diisi (`required`) dan stok minimal `1` (`integer|min:1`).
   - Setelah simpan, redirect ke `/vitamin` dengan pesan *"Data vitamin berhasil ditambahkan !"*.
3. **Hapus Data Vitamin (`POST /vitamin/hapus/{id}` atau `DELETE`)**:
   - Tombol "Hapus" per baris dengan dialog konfirmasi browser (`confirm('Apakah Anda yakin ingin menghapus data vitamin ini?')`).
   - Menghapus baris berdasarkan `id` dan redirect ke `/vitamin` dengan pesan *"Data vitamin berhasil dihapus !"*.

### Struktur Berkas yang Akan Dibuat / Diperbarui

```text
praktikum/
├── xii/
│   └── remedial/
│       └── WEB_LARAVEL/
│           ├── SOAL_REMEDIAL_LARAVEL_XII.md      # Lembar soal lengkap (Instruksi, Dummy, Petunjuk, Raw Blade, Panduan Waktu 90 Menit, Git)
│           ├── database_vitamin.sql              # Skrip DDL & 4 data dummy awal db_apotek_vitamin
│           └── raw_html/
│               ├── index.blade.php               # Template tampilan daftar vitamin + tombol tambah & hapus
│               └── tambah.blade.php              # Template formulir tambah vitamin (3 input sederhana)
└── src/
    └── config/
        └── database.php                          # Menambahkan entri soal id=13 (Remedial Web XII, is_active=0) ke $soalList
```

---

## 4. Tahapan Eksekusi Bertahap (Checklist Fase 1–4)

- [x] **Fase 1:** Membuat struktur folder `xii/remedial/WEB_LARAVEL/raw_html/` dan skrip SQL `database_vitamin.sql`.
- [x] **Fase 2:** Menyusun template antarmuka `raw_html/index.blade.php` dan `raw_html/tambah.blade.php` dengan desain seragam Apotek FarmaMedika yang ringkas dan siap salin.
- [x] **Fase 3:** Menyusun naskah soal lengkap `SOAL_REMEDIAL_LARAVEL_XII.md` beserta panduan alokasi waktu 1,5 jam (90 menit) dan rubrik/ketentuan pengumpulan GitHub.
- [x] **Fase 4:** Mendaftarkan paket soal remedial (`id => 13`) pada `src/config/database.php` (status awal `is_active => 0`) dan memverifikasi keterbacaan berkas pada aplikasi portal PHP (`php -l` & pengecekan path).

---

## 5. Analisis Risiko & Mitigasi

| Risiko | Dampak | Mitigasi |
| :--- | :--- | :--- |
| Siswa lupa override `$primaryKey` di Model Eloquent | Query `find($id)` / `delete()` error | Kolom PK dinamai `id` (standar Laravel) dan ditulis jelas di petunjuk soal. |
| Siswa kesulitan konfigurasi rute `DELETE` spoofing (`@method('DELETE')`) | Tombol hapus error MethodNotAllowed | Form hapus menggunakan `POST` standar (`/vitamin/hapus/{id}`) dengan `@csrf` pada template Blade. |
| Entri `$soalList` baru di `src/config/database.php` tidak otomatis ter-insert jika tabel `soal` sudah berisi 12 baris | Soal remedial belum muncul di kontrol sesi guru | Cek kondisi `if ($existingSoalCount < count($soalList))` pada `database.php` sudah otomatis menangani penambahan jika count bertambah dari 12 menjadi 13! |
| Siswa kehabisan waktu saat setup awal | Tidak sempat selesai dalam 1,5 jam | Menyertakan rincian alokasi waktu per tahap (15m setup, 25m model/controller/route, 30m views/logic, 20m testing & GitHub push). |
