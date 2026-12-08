# LEMBAR SOAL UJIAN REMEDIAL KEDUA PRAKTIKUM (PEMROGRAMAN WEB LARAVEL)

**Mata Pelajaran:** Pemrograman Web dan Perangkat Bergerak  
**Kelas:** XII RPL / PPLG  
**Kategori / Sesi:** Remedial 2 (Remedial Lanjutan) — Web Laravel  
**Materi Uji:** Routing Dasar, Controller, Model Eloquent, Tampil Data, Tambah Data (Validasi Dasar), dan Hapus Data (1 Tabel Sederhana)  
**Studi Kasus:** Buku Antrean Pengiriman Paket — "Ekspedisi KilatExpress"  
**Alokasi Waktu:** 90 Menit (1,5 Jam)  
**Target KKM:** 75 / 100

---

## I. INSTRUKSI UMUM

1. **Unduh Starter Pack Laravel (`base_app.zip`):**  
   Agar tidak perlu menginstal Laravel dari awal, gunakan starter pack yang tersedia di portal lab (`xii/base_app.zip`).  
   Ekstrak ke folder `C:\xampp\htdocs\` dan ubah nama foldernya menjadi:  
   `REMEDIAL2_LARAVEL_NIS_NAMA` *(contoh: `REMEDIAL2_LARAVEL_242507009_FIDA`)*.
2. **Konfigurasi Database:**  
   Import/jalankan skrip SQL pada Bagian II di phpMyAdmin (MySQL), lalu hubungkan file `.env` pada proyek Laravel Anda ke database **`db_ekspedisi_remedial2`**.
3. **Salin Template Blade:**  
   Salin kode template pada Bagian IV ke dalam folder `resources/views/` dengan nama file **`index.blade.php`** dan **`tambah.blade.php`**. Desain tampilan HTML/CSS tidak perlu diubah dan tidak boleh rusak.
4. **Ruang Lingkup Disederhanakan:**  
   Pada ujian remedial kedua ini **TIDAK ADA** fitur Login, Register, Middleware, Halaman Edit, maupun perhitungan ongkir otomatis. Anda hanya perlu membuat **2 halaman** (`index` dan `tambah`) serta fitur **Hapus** untuk 1 tabel (`tb_paket`).
5. **Pengumpulan via GitHub:**  
   Hubungkan folder proyek lokal Anda ke repositori GitHub pribadi berstatus **Public**, lakukan commit & push berkala setiap **30 menit**, dan kumpulkan tautan repositori pada Portal Lab.

---

## II. STRUKTUR DATABASE & DATA DUMMY

Buat database baru bernama **`db_ekspedisi_remedial2`** dan jalankan skrip SQL berikut melalui **phpMyAdmin** (tab SQL) atau unduh berkas `database_paket.sql`:

```sql
CREATE DATABASE IF NOT EXISTS `db_ekspedisi_remedial2`;
USE `db_ekspedisi_remedial2`;

DROP TABLE IF EXISTS `tb_paket`;
CREATE TABLE `tb_paket` (
    `id_paket` INT AUTO_INCREMENT PRIMARY KEY,
    `kode_resi` VARCHAR(20) NOT NULL UNIQUE,
    `nama_pengirim` VARCHAR(100) NOT NULL,
    `tujuan_kota` VARCHAR(100) NOT NULL,
    `berat_kg` INT NOT NULL,
    `tanggal_kirim` DATE NOT NULL,
    `status` ENUM('Diproses', 'Terkirim') NOT NULL DEFAULT 'Diproses',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `tb_paket` (`kode_resi`, `nama_pengirim`, `tujuan_kota`, `berat_kg`, `tanggal_kirim`, `status`) VALUES
('KLT-001', 'Andi Pratama', 'Bandung', 3, '2026-12-07', 'Diproses'),
('KLT-002', 'Siti Nurhaliza', 'Surabaya', 5, '2026-12-07', 'Diproses'),
('KLT-003', 'Budi Hartono', 'Yogyakarta', 2, '2026-12-06', 'Terkirim'),
('KLT-004', 'Dewi Lestari', 'Semarang', 4, '2026-12-06', 'Terkirim');
```

### Ringkasan Kolom Tabel `tb_paket`

| Nama Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id_paket` | `INT` (PK, Auto Increment) | ID unik paket *(perhatikan: bukan `id`)* |
| `kode_resi` | `VARCHAR(20)` (Unique) | Kode resi pengiriman (misal `KLT-005`) |
| `nama_pengirim` | `VARCHAR(100)` | Nama lengkap pengirim paket |
| `tujuan_kota` | `VARCHAR(100)` | Kota tujuan pengiriman |
| `berat_kg` | `INT` | Berat paket dalam kilogram |
| `tanggal_kirim` | `DATE` | Tanggal pencatatan pengiriman |
| `status` | `ENUM('Diproses', 'Terkirim')` | Status paket *(default: `'Diproses'`)* |

> **Catatan Model Eloquent:** Karena nama tabel adalah `tb_paket` dan primary key-nya `id_paket`, pastikan di dalam Model `Paket` Anda menuliskan:
> - `protected $table = 'tb_paket';`
> - `protected $primaryKey = 'id_paket';`
> - `protected $fillable = ['kode_resi', 'nama_pengirim', 'tujuan_kota', 'berat_kg', 'tanggal_kirim', 'status'];`

---

## III. PETUNJUK SOAL & SPESIFIKASI FITUR

### 1. Konfigurasi Rute, Model, dan Controller (Saran: `PaketController`)
Buat 1 Controller (`PaketController`) dan 1 Model (`Paket`), lalu daftarkan rute pada `routes/web.php`:
- `GET /` atau `GET /paket` → menampilkan halaman utama daftar paket (`index.blade.php`).
- `GET /paket/tambah` → menampilkan halaman form tambah paket (`tambah.blade.php`).
- `POST /paket/simpan` → memproses penyimpanan data paket baru ke database.
- `POST /paket/hapus/{id}` *(atau `DELETE /paket/hapus/{id}`)* → menghapus data paket berdasarkan `id_paket`.

### 2. Halaman Daftar Pengiriman Paket (`index.blade.php`)
* Menampilkan seluruh data dari `tb_paket` ke dalam tabel HTML menggunakan perulangan Blade (`@foreach`), diurutkan dari data yang paling baru (`orderBy('id_paket', 'desc')`).
* Menampilkan nomor urut baris secara otomatis (`1, 2, 3, ...` menggunakan `$loop->iteration`).
* Menampilkan badge status pengiriman:
  * Jika status **`Diproses`** → gunakan class `badge-diproses`.
  * Jika status **`Terkirim`** → gunakan class `badge-terkirim`.
* Pada **2 Kartu Ringkasan** di atas tabel, tampilkan angka dinamis dari database:
  * **Total Data Paket:** jumlah seluruh baris pada `tb_paket`.
  * **Paket Masih Diproses:** jumlah baris dengan `status = 'Diproses'`.
* Jika ada pesan sukses dari session (`session('success')`), tampilkan di kotak notifikasi `.alert-success`.

### 3. Halaman Tambah Paket Baru (`tambah.blade.php`)
* Pastikan form memiliki `method="POST"`, atribut `action` yang mengarah ke rute `/paket/simpan`, dan token keamanan **`@csrf`**.
* Lakukan **validasi input dasar** pada Controller menggunakan `$request->validate([...])`:
  * `kode_resi` → `required|unique:tb_paket,kode_resi`
  * `nama_pengirim` → `required`
  * `tujuan_kota` → `required`
  * `berat_kg` → `required|integer|min:1`
  * `tanggal_kirim` → `required|date`
* Apabila validasi gagal (ada field kosong, berat <= 0, atau resi duplikat), tampilkan daftar pesan error (`$errors->any()`) pada kotak `.alert-error` di atas form.
* Jika validasi berhasil:
  * Simpan data ke `tb_paket` dengan nilai kolom `status` otomatis diset **`'Diproses'`**.
  * Redirect ke `/paket` disertai pesan flash: `"Data paket berhasil ditambahkan!"`.

### 4. Hapus Data Paket
* Setiap baris pada tabel memiliki tombol **Hapus** yang dibungkus `<form>` dengan konfirmasi JavaScript (`onsubmit="return confirm(...)"`) dan `@csrf`.
* Ketika pengguna mengonfirmasi hapus, data tersebut dihapus dari `tb_paket` berdasarkan `id_paket`.
* Halaman kembali ke `/paket` disertai pesan flash: `"Data paket berhasil dihapus!"`.

---

## IV. KODE RAW BLADE TEMPLATE (SIAP SALIN)

Salin kode di bawah ini ke `resources/views/index.blade.php` dan `resources/views/tambah.blade.php`, lalu lengkapi bagian Blade (`@csrf`, `action`, `@foreach`, variabel data, dan kondisi flash message/error).

### 1. Template Daftar Paket (`resources/views/index.blade.php`)

```html
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Daftar Pengiriman Paket - Ekspedisi KilatExpress</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        body {
            background-color: #f8fafc;
            color: #1e293b;
            padding: 30px 20px;
        }
        .container {
            max-width: 1020px;
            margin: 0 auto;
        }
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 22px;
            background: #ffffff;
            padding: 22px 28px;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.03);
        }
        .header-title h2 {
            color: #1d4ed8;
            font-size: 22px;
            margin-bottom: 4px;
        }
        .header-title p {
            color: #2563eb;
            font-size: 13.5px;
        }
        .btn-add {
            background-color: #1d4ed8;
            color: #ffffff;
            text-decoration: none;
            padding: 10px 18px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            display: inline-block;
        }
        .btn-add:hover {
            background-color: #1e40af;
        }
        .alert-success {
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13.5px;
            margin-bottom: 20px;
            background-color: #dcfce7;
            color: #166534;
            border: 1px solid #bbf7d0;
        }
        .summary-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 16px;
            margin-bottom: 22px;
        }
        .card-stat {
            background: #ffffff;
            padding: 18px 20px;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
        }
        .card-stat h4 {
            color: #64748b;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 6px;
        }
        .card-stat .value {
            font-size: 22px;
            font-weight: 700;
            color: #1d4ed8;
        }
        .table-responsive {
            background: #ffffff;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.03);
            overflow-x: auto;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }
        thead {
            background-color: #f1f5f9;
        }
        th {
            padding: 13px 16px;
            font-size: 13px;
            font-weight: 700;
            color: #334155;
            border-bottom: 2px solid #cbd5e1;
        }
        td {
            padding: 13px 16px;
            font-size: 13.5px;
            color: #1e293b;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
        }
        tbody tr:hover {
            background-color: #f8fafc;
        }
        .badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: 600;
        }
        .badge-diproses {
            background-color: #fef9c3;
            color: #854d0e;
            border: 1px solid #fde047;
        }
        .badge-terkirim {
            background-color: #dcfce7;
            color: #166534;
            border: 1px solid #bbf7d0;
        }
        .btn-delete {
            background-color: #fee2e2;
            color: #dc2626;
            border: 1px solid #fecaca;
            padding: 5px 12px;
            border-radius: 5px;
            font-size: 12.5px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-delete:hover {
            background-color: #fecaca;
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="header-section">
            <div class="header-title">
                <h2>Daftar Pengiriman Paket</h2>
                <p>Buku Antrean Logistik — Ekspedisi KilatExpress</p>
            </div>
            <!-- Arahkan href ke route tambah paket -->
            <a href="/paket/tambah" class="btn-add">+ Catat Paket Baru</a>
        </div>

        <!-- Tampilkan alert ini hanya jika ada session('success') -->
        <div class="alert-success">
            Pesan notifikasi sukses ditampilkan di sini.
        </div>

        <div class="summary-cards">
            <div class="card-stat">
                <h4>Total Data Paket</h4>
                <div class="value">0 Paket</div>
            </div>
            <div class="card-stat">
                <h4>Paket Masih Diproses</h4>
                <div class="value">0 Paket</div>
            </div>
        </div>

        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Kode Resi</th>
                        <th>Nama Pengirim</th>
                        <th>Kota Tujuan</th>
                        <th>Berat (Kg)</th>
                        <th>Tanggal Kirim</th>
                        <th>Status</th>
                        <th>Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- Ganti baris contoh di bawah ini dengan @foreach dari database -->
                    <tr>
                        <td>1</td>
                        <td><strong>KLT-001</strong></td>
                        <td>Andi Pratama</td>
                        <td>Bandung</td>
                        <td>3 Kg</td>
                        <td>2026-12-07</td>
                        <td><span class="badge badge-diproses">Diproses</span></td>
                        <td>
                            <form action="/paket/hapus/1" method="POST" onsubmit="return confirm('Apakah Anda yakin ingin menghapus data paket ini?')">
                                <!-- Jangan lupa tambahkan @csrf -->
                                <button type="submit" class="btn-delete">Hapus</button>
                            </form>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>
```

---

### 2. Template Tambah Paket (`resources/views/tambah.blade.php`)

```html
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catat Paket Baru - Ekspedisi KilatExpress</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        body {
            background-color: #f8fafc;
            color: #1e293b;
            padding: 35px 20px;
        }
        .form-card {
            max-width: 540px;
            margin: 0 auto;
            background: #ffffff;
            padding: 32px;
            border-radius: 12px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 16px rgba(0,0,0,0.04);
        }
        .form-header {
            margin-bottom: 22px;
            border-bottom: 1px solid #f1f5f9;
            padding-bottom: 14px;
        }
        .form-header h2 {
            color: #1d4ed8;
            font-size: 21px;
            margin-bottom: 4px;
        }
        .form-header p {
            color: #64748b;
            font-size: 13px;
        }
        .alert-error {
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 18px;
            background-color: #fef2f2;
            color: #991b1b;
            border: 1px solid #fecaca;
        }
        .form-group {
            margin-bottom: 16px;
        }
        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-size: 13px;
            font-weight: 600;
            color: #1d4ed8;
        }
        .form-control {
            width: 100%;
            padding: 10px 14px;
            border: 1.5px solid #cbd5e1;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
        }
        .form-control:focus {
            border-color: #2563eb;
        }
        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 22px;
        }
        .btn-save {
            flex: 2;
            padding: 11px;
            background-color: #1d4ed8;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-save:hover {
            background-color: #1e40af;
        }
        .btn-back {
            flex: 1;
            padding: 11px;
            background-color: #f1f5f9;
            color: #475569;
            text-align: center;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
        }
        .btn-back:hover {
            background-color: #e2e8f0;
        }
    </style>
</head>
<body>

    <div class="form-card">
        <div class="form-header">
            <h2>Catat Pengiriman Paket Baru</h2>
            <p>Isi data pengirim dan tujuan untuk dimasukkan ke antrean pengiriman</p>
        </div>

        <!-- Tampilkan blok ini hanya jika $errors->any() -->
        <div class="alert-error">
            Pesan error validasi ditampilkan di sini.
        </div>

        <!-- Arahkan action ke route /paket/simpan dan jangan lupa @csrf -->
        <form action="/paket/simpan" method="POST">
            <div class="form-group">
                <label>Kode Resi</label>
                <input type="text" name="kode_resi" class="form-control" placeholder="Contoh: KLT-005">
            </div>

            <div class="form-group">
                <label>Nama Pengirim</label>
                <input type="text" name="nama_pengirim" class="form-control" placeholder="Contoh: Raka Pratama">
            </div>

            <div class="form-group">
                <label>Kota Tujuan</label>
                <input type="text" name="tujuan_kota" class="form-control" placeholder="Contoh: Malang">
            </div>

            <div class="form-group">
                <label>Berat Paket (Kg)</label>
                <input type="number" name="berat_kg" class="form-control" placeholder="Contoh: 2">
            </div>

            <div class="form-group">
                <label>Tanggal Kirim</label>
                <input type="date" name="tanggal_kirim" class="form-control">
            </div>

            <div class="btn-group">
                <a href="/paket" class="btn-back">Kembali</a>
                <button type="submit" class="btn-save">Simpan Paket</button>
            </div>
        </form>
    </div>

</body>
</html>
```

---

## V. PANDUAN PEMBAGIAN WAKTU & GIT COMMIT (90 MENIT)

Agar pekerjaan selesai tepat waktu dalam **1,5 jam (90 menit)**, ikuti pembagian waktu dan jadwal commit berikut:

1. **Menit 0 – 30 (Setup & Database):**
   - Ekstrak `base_app.zip`, atur `.env`, import `db_ekspedisi_remedial2`, buat Model `Paket`, dan salin file `index.blade.php` serta `tambah.blade.php`.
   - **Commit & Push 1:** `git commit -m "chore: setup proyek remedial 2, konfigurasi env, model Paket, dan view blade"`
2. **Menit 30 – 60 (Read Data & Ringkasan):**
   - Buat `PaketController`, daftarkan rute `/` dan `/paket`, tampilkan data `tb_paket` ke tabel beserta kartu ringkasan.
   - **Commit & Push 2:** `git commit -m "feat: implementasi tampil daftar pengiriman paket dan kartu ringkasan"`
3. **Menit 60 – 90 (Tambah, Validasi, Hapus & Uji Coba):**
   - Implementasikan form tambah data (`/paket/tambah` & `/paket/simpan`) beserta validasi `required`, `unique`, `integer|min:1`, `@csrf`, flash message, serta tombol hapus data.
   - Uji seluruh fitur di browser sebelum mengumpulkan link GitHub ke Portal Lab.
   - **Commit & Push 3:** `git commit -m "feat: implementasi tambah paket, validasi input, dan fitur hapus"`

---

## VI. RUBRIK PENILAIAN REMEDIAL 2 (TOTAL: 100 POIN)

| Komponen Penilaian | Bobot | Indikator Keberhasilan |
| :--- | :---: | :--- |
| **1. Konfigurasi DB, `.env`, & Model** | 20 Poin | Database `db_ekspedisi_remedial2` terhubung tanpa error, Model `Paket` mengarah tepat ke `tb_paket` dan `id_paket`. |
| **2. Routing & Tampil Data (`index`)** | 30 Poin | Rute berjalan tanpa typo, data tampil urut terbaru dengan nomor urut, badge status sesuai (`Diproses`/`Terkirim`), dan 2 kartu ringkasan akurat. |
| **3. Tambah Data & Validasi (`tambah`)** | 30 Poin | Form memakai `@csrf` dan `action` yang benar, validasi input & cek duplikat `kode_resi` berjalan dengan pesan error, data tersimpan dengan status default `'Diproses'`, dan flash message muncul. |
| **4. Hapus Data & Disiplin Git** | 20 Poin | Tombol Hapus menghapus baris yang dipilih dengan konfirmasi, serta terdapat minimal 3 commit berkala dengan pesan commit yang jelas di repositori Public. |
