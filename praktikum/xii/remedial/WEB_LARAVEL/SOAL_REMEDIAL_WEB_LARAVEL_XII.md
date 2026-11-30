# LEMBAR SOAL UJIAN PRAKTIKUM REMEDIAL (PEMROGRAMAN WEB LARAVEL)

**Mata Pelajaran:** Pemrograman Web dan Perangkat Bergerak  
**Kelas:** XII RPL / PPLG  
**Kategori / Sesi:** Remedial Praktikum Web (Framework Laravel)  
**Materi Uji:** Routing Dasar, Controller, Model Eloquent, Tampil Data, Tambah Data (Validasi Dasar), dan Hapus Data (1 Tabel Sederhana)  
**Studi Kasus:** Buku Antrean Kunjungan Pasien — "Apotek FarmaMedika"  
**Alokasi Waktu:** 90 Menit (1,5 Jam)  
**Target KKM:** 75 / 100  

---

## I. INSTRUKSI UMUM

1. **Unduh Starter Pack Laravel (`base_app.zip`):**  
   Agar tidak perlu menginstal Laravel dari awal, gunakan starter pack yang tersedia di portal lab (`xii/base_app.zip`).  
   Ekstrak ke folder `C:\xampp\htdocs\` dan ubah nama foldernya menjadi:  
   `REMEDIAL_LARAVEL_NIS_NAMA` *(contoh: `REMEDIAL_LARAVEL_242507009_FIDA`)*.
2. **Konfigurasi Database:**  
   Import/jalankan skrip SQL pada Bagian II di phpMyAdmin (MySQL), lalu hubungkan file `.env` pada proyek Laravel Anda ke database **`db_apotek_remedial`**.
3. **Salin Template Blade:**  
   Salin kode template pada Bagian IV ke dalam folder `resources/views/` dengan nama file **`index.blade.php`** dan **`tambah.blade.php`**. Desain tampilan HTML/CSS tidak perlu diubah dan tidak boleh rusak.
4. **Ruang Lingkup Disederhanakan:**  
   Pada ujian remedial ini **TIDAK ADA** fitur Login, Register, Middleware, Halaman Edit, maupun perhitungan diskon. Anda hanya perlu membuat **2 halaman** (`index` dan `tambah`) serta fitur **Hapus** untuk 1 tabel (`tb_kunjungan`).
5. **Pengumpulan via GitHub:**  
   Hubungkan folder proyek lokal Anda ke repositori GitHub pribadi berstatus **Public**, lakukan commit & push berkala setiap **30 menit**, dan kumpulkan tautan repositori pada Portal Lab.

---

## II. STRUKTUR DATABASE & DATA DUMMY

Buat database baru bernama **`db_apotek_remedial`** dan jalankan skrip SQL berikut melalui **phpMyAdmin** (tab SQL):

```sql
CREATE DATABASE IF NOT EXISTS `db_apotek_remedial`;
USE `db_apotek_remedial`;

DROP TABLE IF EXISTS `tb_kunjungan`;
CREATE TABLE `tb_kunjungan` (
    `id_kunjungan` INT AUTO_INCREMENT PRIMARY KEY,
    `nama_pasien` VARCHAR(100) NOT NULL,
    `no_telepon` VARCHAR(20) NOT NULL,
    `keluhan` TEXT NOT NULL,
    `tanggal_kunjungan` DATE NOT NULL,
    `status` ENUM('Menunggu', 'Selesai') NOT NULL DEFAULT 'Menunggu',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `tb_kunjungan` (`nama_pasien`, `no_telepon`, `keluhan`, `tanggal_kunjungan`, `status`) VALUES
('Rina Safitri', '081234567891', 'Konsultasi obat batuk berdahak dan vitamin', '2026-11-25', 'Menunggu'),
('Dani Pratama', '081298765432', 'Tebus resep obat demam anak', '2026-11-25', 'Menunggu'),
('Siti Rahma', '085711223344', 'Cek tekanan darah rutin', '2026-11-24', 'Selesai'),
('Budi Santoso', '081344556677', 'Keluhan nyeri lambung / maag', '2026-11-24', 'Selesai');
```

### Ringkasan Kolom Tabel `tb_kunjungan`

| Nama Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id_kunjungan` | `INT` (PK, Auto Increment) | ID unik kunjungan *(perhatikan: bukan `id`)* |
| `nama_pasien` | `VARCHAR(100)` | Nama lengkap pasien |
| `no_telepon` | `VARCHAR(20)` | Nomor HP / WhatsApp pasien |
| `keluhan` | `TEXT` | Keluhan singkat atau keperluan pasien |
| `tanggal_kunjungan` | `DATE` | Tanggal kunjungan |
| `status` | `ENUM('Menunggu', 'Selesai')` | Status antrean *(default: `'Menunggu'`)* |

> **Catatan Model Eloquent:** Karena nama tabel adalah `tb_kunjungan` dan primary key-nya `id_kunjungan`, pastikan di dalam Model `Kunjungan` Anda menuliskan:
> - `protected $table = 'tb_kunjungan';`
> - `protected $primaryKey = 'id_kunjungan';`
> - `protected $fillable = ['nama_pasien', 'no_telepon', 'keluhan', 'tanggal_kunjungan', 'status'];`

---

## III. PETUNJUK SOAL & SPESIFIKASI FITUR

### 1. Konfigurasi Rute, Model, dan Controller (Saran: `KunjunganController`)
Buat 1 Controller (`KunjunganController`) dan 1 Model (`Kunjungan`), lalu daftarkan rute pada `routes/web.php`:
- `GET /` atau `GET /kunjungan` $\rightarrow$ menampilkan halaman utama daftar kunjungan (`index.blade.php`).
- `GET /kunjungan/tambah` $\rightarrow$ menampilkan halaman form tambah kunjungan (`tambah.blade.php`).
- `POST /kunjungan/simpan` $\rightarrow$ memproses penyimpanan data kunjungan baru ke database.
- `POST /kunjungan/hapus/{id}` *(atau `DELETE /kunjungan/hapus/{id}`)* $\rightarrow$ menghapus data kunjungan berdasarkan `id_kunjungan`.

### 2. Halaman Daftar Kunjungan Pasien (`index.blade.php`)
* Menampilkan seluruh data dari `tb_kunjungan` ke dalam tabel HTML menggunakan perulangan Blade (`@foreach`), diurutkan dari data yang paling baru (`orderBy('id_kunjungan', 'desc')`).
* Menampilkan nomor urut baris secara otomatis (`1, 2, 3, ...` menggunakan `$loop->iteration`).
* Menampilkan badge status antrean:
  * Jika status **`Menunggu`** $\rightarrow$ gunakan class `badge-menunggu`.
  * Jika status **`Selesai`** $\rightarrow$ gunakan class `badge-selesai`.
* Pada **2 Kartu Ringkasan** di atas tabel, tampilkan angka dinamis dari database:
  * **Total Data Kunjungan:** jumlah seluruh baris pada `tb_kunjungan`.
  * **Pasien Masih Menunggu:** jumlah baris dengan `status = 'Menunggu'`.
* Jika ada pesan sukses dari session (`session('success')`), tampilkan di kotak notifikasi `.alert-success`.

### 3. Halaman Tambah Kunjungan Baru (`tambah.blade.php`)
* Pastikan form memiliki `method="POST"`, atribut `action` yang mengarah ke rute `/kunjungan/simpan`, dan token keamanan **`@csrf`**.
* Lakukan **validasi input dasar** pada Controller menggunakan `$request->validate([...])`:
  * `nama_pasien` $\rightarrow$ `required`
  * `no_telepon` $\rightarrow$ `required`
  * `keluhan` $\rightarrow$ `required`
  * `tanggal_kunjungan` $\rightarrow$ `required|date`
* Apabila validasi gagal (ada field kosong), tampilkan daftar pesan error (`$errors->any()`) pada kotak `.alert-error` di atas form.
* Jika validasi berhasil:
  * Simpan data ke `tb_kunjungan` dengan nilai kolom `status` otomatis diset **`'Menunggu'`**.
  * Redirect ke `/kunjungan` disertai pesan flash: `"Data kunjungan pasien berhasil ditambahkan!"`.

### 4. Hapus Data Kunjungan
* Setiap baris pada tabel memiliki tombol **Hapus** yang dibungkus `<form>` dengan konfirmasi JavaScript (`onsubmit="return confirm(...)"`) dan `@csrf`.
* Ketika pengguna mengonfirmasi hapus, data tersebut dihapus dari `tb_kunjungan` berdasarkan `id_kunjungan`.
* Halaman kembali ke `/kunjungan` disertai pesan flash: `"Data kunjungan berhasil dihapus!"`.

---

## IV. KODE RAW BLADE TEMPLATE (SIAP SALIN)

Salin kode di bawah ini ke `resources/views/index.blade.php` dan `resources/views/tambah.blade.php`, lalu lengkapi bagian Blade (`@csrf`, `action`, `@foreach`, variabel data, dan kondisi flash message/error).

### 1. Template Daftar Kunjungan (`resources/views/index.blade.php`)

```html
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Daftar Kunjungan Pasien - Apotek FarmaMedika</title>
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
            max-width: 1000px;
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
            color: #166534;
            font-size: 22px;
            margin-bottom: 4px;
        }
        .header-title p {
            color: #15803d;
            font-size: 13.5px;
        }
        .btn-add {
            background-color: #166534;
            color: #ffffff;
            text-decoration: none;
            padding: 10px 18px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            display: inline-block;
        }
        .btn-add:hover {
            background-color: #14532d;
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
            color: #166534;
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
        .badge-menunggu {
            background-color: #fef9c3;
            color: #854d0e;
            border: 1px solid #fde047;
        }
        .badge-selesai {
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
                <h2>Daftar Kunjungan Pasien</h2>
                <p>Buku Antrean Layanan Konsultasi — Apotek FarmaMedika</p>
            </div>
            <!-- Arahkan href ke route tambah kunjungan -->
            <a href="/kunjungan/tambah" class="btn-add">+ Catat Kunjungan</a>
        </div>

        <!-- Tampilkan alert ini hanya jika ada session('success') -->
        <div class="alert-success">
            Pesan notifikasi sukses ditampilkan di sini.
        </div>

        <div class="summary-cards">
            <div class="card-stat">
                <h4>Total Data Kunjungan</h4>
                <div class="value">0 Pasien</div>
            </div>
            <div class="card-stat">
                <h4>Pasien Masih Menunggu</h4>
                <div class="value">0 Pasien</div>
            </div>
        </div>

        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Nama Pasien</th>
                        <th>No. Telepon</th>
                        <th>Keluhan / Keperluan</th>
                        <th>Tanggal</th>
                        <th>Status</th>
                        <th>Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- Ganti baris contoh di bawah ini dengan @foreach dari database -->
                    <tr>
                        <td>1</td>
                        <td><strong>Rina Safitri</strong></td>
                        <td>081234567891</td>
                        <td>Konsultasi obat batuk berdahak dan vitamin</td>
                        <td>2026-11-25</td>
                        <td><span class="badge badge-menunggu">Menunggu</span></td>
                        <td>
                            <form action="/kunjungan/hapus/1" method="POST" onsubmit="return confirm('Apakah Anda yakin ingin menghapus data kunjungan ini?')">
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

### 2. Template Tambah Kunjungan (`resources/views/tambah.blade.php`)

```html
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catat Kunjungan Baru - Apotek FarmaMedika</title>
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
            color: #166534;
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
            color: #166534;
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
            border-color: #16a34a;
        }
        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 22px;
        }
        .btn-save {
            flex: 2;
            padding: 11px;
            background-color: #166534;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-save:hover {
            background-color: #14532d;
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
            <h2>Catat Kunjungan Pasien Baru</h2>
            <p>Isi data pasien dan keluhan untuk dimasukkan ke daftar antrean</p>
        </div>

        <!-- Tampilkan blok ini hanya jika $errors->any() -->
        <div class="alert-error">
            Pesan error validasi ditampilkan di sini.
        </div>

        <!-- Arahkan action ke route /kunjungan/simpan dan jangan lupa @csrf -->
        <form action="/kunjungan/simpan" method="POST">
            <div class="form-group">
                <label>Nama Lengkap Pasien</label>
                <input type="text" name="nama_pasien" class="form-control" placeholder="Contoh: Andi Wijaya">
            </div>

            <div class="form-group">
                <label>Nomor Telepon / WhatsApp</label>
                <input type="text" name="no_telepon" class="form-control" placeholder="Contoh: 081234567890">
            </div>

            <div class="form-group">
                <label>Keluhan / Keperluan</label>
                <textarea name="keluhan" class="form-control" rows="3" placeholder="Tuliskan keluhan pasien secara singkat"></textarea>
            </div>

            <div class="form-group">
                <label>Tanggal Kunjungan</label>
                <input type="date" name="tanggal_kunjungan" class="form-control">
            </div>

            <div class="btn-group">
                <a href="/kunjungan" class="btn-back">Kembali</a>
                <button type="submit" class="btn-save">Simpan Kunjungan</button>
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
   - Ekstrak `base_app.zip`, atur `.env`, import `db_apotek_remedial`, buat Model `Kunjungan`, dan salin file `index.blade.php` serta `tambah.blade.php`.
   - **Commit & Push 1:** `git commit -m "chore: setup proyek remedial, konfigurasi env, model Kunjungan, dan view blade"`
2. **Menit 30 – 60 (Read Data & Ringkasan):**
   - Buat `KunjunganController`, daftarkan rute `/` dan `/kunjungan`, tampilkan data `tb_kunjungan` ke tabel beserta kartu ringkasan.
   - **Commit & Push 2:** `git commit -m "feat: implementasi tampil daftar kunjungan pasien dan kartu ringkasan"`
3. **Menit 60 – 90 (Tambah, Validasi, Hapus & Uji Coba):**
   - Implementasikan form tambah data (`/kunjungan/tambah` & `/kunjungan/simpan`) beserta validasi `required`, `@csrf`, flash message, serta tombol hapus data.
   - Uji seluruh fitur di browser sebelum mengumpulkan link GitHub ke Portal Lab.
   - **Commit & Push 3:** `git commit -m "feat: implementasi tambah data kunjungan, validasi input, dan fitur hapus"`

---

## VI. RUBRIK PENILAIAN REMEDIAL (TOTAL: 100 POIN)

| Komponen Penilaian | Bobot | Indikator Keberhasilan |
| :--- | :---: | :--- |
| **1. Konfigurasi DB, `.env`, & Model** | 20 Poin | Database `db_apotek_remedial` terhubung tanpa error, Model `Kunjungan` mengarah tepat ke `tb_kunjungan` dan `id_kunjungan`. |
| **2. Routing & Tampil Data (`index`)** | 30 Poin | Rute berjalan tanpa typo, data tampil urut terbaru dengan nomor urut, badge status sesuai (`Menunggu`/`Selesai`), dan 2 kartu ringkasan akurat. |
| **3. Tambah Data & Validasi (`tambah`)** | 30 Poin | Form memakai `@csrf` dan `action` yang benar, validasi `required` berjalan dengan pesan error, data tersimpan dengan status default `'Menunggu'`, dan flash message muncul. |
| **4. Hapus Data & Disiplin Git** | 20 Poin | Tombol Hapus menghapus baris yang dipilih dengan konfirmasi, serta terdapat minimal 3 commit berkala dengan pesan commit yang jelas. |
