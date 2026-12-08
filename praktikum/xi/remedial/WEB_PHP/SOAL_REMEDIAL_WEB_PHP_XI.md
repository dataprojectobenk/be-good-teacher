# LEMBAR SOAL UJIAN PRAKTIKUM REMEDIAL (PEMROGRAMAN WEB PHP)

**Mata Pelajaran:** Pemrograman Web dan Perangkat Bergerak  
**Kelas:** XI RPL / PPLG  
**Kategori / Sesi:** Remedial Praktikum Web (PHP Native & MySQL)  
**Materi Uji:** Koneksi Database MySQLi, Tampil Data (`SELECT`), Kartu Ringkasan, Tambah Data (`INSERT`) + Validasi Input Dasar, dan Hapus Data (`DELETE`) pada 1 Tabel Sederhana  
**Studi Kasus:** Buku Antrean Pesanan Meja — "Kedai Kopi Nusantara"  
**Alokasi Waktu:** 90 Menit (1,5 Jam)  
**Target KKM:** 75 / 100

---

## I. INSTRUKSI UMUM

1. **Pembuatan Folder Proyek:**  
   Buat folder kerja baru di dalam `C:\xampp\htdocs\` dengan format nama:  
   `REMEDIAL_WEB_XI_NIS_NAMA` *(contoh: `REMEDIAL_WEB_XI_0092165080_ARVAND`)*.
2. **Konfigurasi Database:**  
   Import/jalankan berkas **`database_pesanan.sql`** melalui **phpMyAdmin** (MySQL XAMPP) agar database **`db_kopi_remedial_web`** beserta tabel **`tb_pesanan`** dan 5 data dummy awalnya tersedia.
3. **Salin Template Tampilan:**  
   Salin kode template pada Bagian IV menjadi berkas **`index.php`** dan **`tambah.php`** di dalam folder proyek Anda. Desain HTML/CSS tidak perlu diubah dan tidak boleh rusak.
4. **Ruang Lingkup Disederhanakan (Fokus Ketuntasan 90 Menit):**  
   Pada ujian remedial ini **TIDAK ADA** fitur Login, Register, Session Auth, Halaman Edit/Ubah, maupun perhitungan diskon. Anda cukup membuat **4 berkas PHP** sederhana:
   - `koneksi.php` (koneksi ke MySQL)
   - `index.php` (tampil daftar pesanan & 2 kartu ringkasan)
   - `tambah.php` (form tambah pesanan + validasi dasar)
   - `hapus.php` (proses hapus pesanan berdasarkan `id_pesanan`)
5. **Pengumpulan via GitHub:**  
   Unggah folder proyek Anda ke repositori GitHub pribadi berstatus **Public** melalui Terminal, lakukan **minimal 3 kali commit & push berkala setiap 30 menit**, lalu kumpulkan tautan repositori pada Portal Lab.

---

## II. STRUKTUR DATABASE & DATA DUMMY

Import berkas `database_pesanan.sql` atau jalankan skrip SQL berikut melalui **phpMyAdmin** (tab SQL):

```sql
CREATE DATABASE IF NOT EXISTS `db_kopi_remedial_web`;
USE `db_kopi_remedial_web`;

DROP TABLE IF EXISTS `tb_pesanan`;
CREATE TABLE `tb_pesanan` (
    `id_pesanan` INT AUTO_INCREMENT PRIMARY KEY,
    `nama_pelanggan` VARCHAR(100) NOT NULL,
    `no_meja` VARCHAR(15) NOT NULL,
    `menu_pesanan` VARCHAR(150) NOT NULL,
    `jumlah` INT NOT NULL,
    `status` ENUM('Diproses', 'Selesai') NOT NULL DEFAULT 'Diproses',
    `waktu_pesan` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `tb_pesanan` (`nama_pelanggan`, `no_meja`, `menu_pesanan`, `jumlah`, `status`) VALUES
('Nadia Kartika', 'M-01', 'Caramel Macchiato Ice', 2, 'Diproses'),
('Dimas Saputra', 'M-04', 'Espresso Single Origin Gayo', 1, 'Diproses'),
('Salsa Amelia', 'M-02', 'Matcha Latte Signature', 2, 'Selesai'),
('Raka Pratama', 'M-07', 'Croissant Butter Almond', 3, 'Selesai'),
('Bagas Wijaya', 'M-03', 'Earl Grey Milk Tea', 1, 'Diproses');
```

### Ringkasan Kolom Tabel `tb_pesanan`

| Nama Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id_pesanan` | `INT` (PK, Auto Increment) | ID unik pesanan |
| `nama_pelanggan` | `VARCHAR(100)` | Nama pelanggan yang memesan |
| `no_meja` | `VARCHAR(15)` | Nomor meja pelanggan (contoh: `M-01`) |
| `menu_pesanan` | `VARCHAR(150)` | Nama menu yang dipesan |
| `jumlah` | `INT` | Jumlah porsi pesanan |
| `status` | `ENUM('Diproses', 'Selesai')` | Status pengerjaan *(default: `'Diproses'`)* |
| `waktu_pesan` | `TIMESTAMP` | Waktu otomatis pesanan dicatat |

* **Ringkasan Awal yang Diharapkan:** Total Pesanan Tercatat = **5 Pesanan**, Pesanan Sedang Diproses = **3 Pesanan**.

---

## III. PETUNJUK SOAL & SPESIFIKASI FITUR

### 1. Koneksi Basis Data (`koneksi.php`)
* Buat berkas `koneksi.php` yang menghubungkan PHP ke database **`db_kopi_remedial_web`** menggunakan `mysqli_connect("localhost", "root", "", "db_kopi_remedial_web")` (atau PDO).
* Tampilkan pesan error yang jelas jika koneksi gagal (`if (!$conn) { die(...); }`).
* Sertakan `koneksi.php` pada `index.php`, `tambah.php`, dan `hapus.php` menggunakan `require 'koneksi.php';`.

### 2. Halaman Daftar Antrean Pesanan (`index.php`)
* Menampilkan seluruh data dari tabel `tb_pesanan` ke dalam tabel HTML menggunakan perulangan PHP (`while ($row = mysqli_fetch_assoc($query))`), diurutkan dari pesanan paling baru (`ORDER BY id_pesanan DESC`).
* Menampilkan nomor urut baris secara otomatis (`1, 2, 3, ...` menggunakan variabel `$no = 1; $no++`).
* Menampilkan badge status pesanan:
  * Jika `status == 'Diproses'` $\rightarrow$ tampilkan `<span class="badge badge-diproses">Diproses</span>`.
  * Jika `status == 'Selesai'` $\rightarrow$ tampilkan `<span class="badge badge-selesai">Selesai</span>`.
* Pada **2 Kartu Ringkasan** di atas tabel, tampilkan angka dinamis dari database:
  * **Total Pesanan Tercatat:** jumlah seluruh baris pada `tb_pesanan`.
  * **Pesanan Sedang Diproses:** jumlah baris dengan `status = 'Diproses'`.

### 3. Halaman Tambah Pesanan Baru (`tambah.php`)
* Tangkap kiriman form dengan `$_SERVER['REQUEST_METHOD'] === 'POST'` (atau `isset($_POST['simpan'])`).
* Lakukan **validasi input dasar** di sisi PHP:
  * Jika `nama_pelanggan`, `no_meja`, `menu_pesanan`, atau `jumlah` kosong $\rightarrow$ tampilkan kotak `.alert-error` berisi pesan: *"Semua field wajib diisi !"*.
  * Jika nilai `jumlah` kurang dari atau sama dengan 0 (`(int)$jumlah <= 0`) $\rightarrow$ tampilkan kotak `.alert-error` berisi pesan: *"Jumlah porsi harus lebih dari 0 !"*.
* Pastikan blok `.alert-error` hanya muncul ketika ada pesan error validasi (`<?php if (!empty($error)): ?> ... <?php endif; ?>`).
* Jika seluruh validasi lolos:
  * Simpan data ke `tb_pesanan` dengan status otomatis **`'Diproses'`**.
  * Alihkan halaman kembali ke `index.php` menggunakan `header("Location: index.php"); exit;`.

### 4. Hapus Data Pesanan (`hapus.php`)
* Pada setiap baris tabel di `index.php`, tombol **Hapus** mengarah ke `hapus.php?id=<id_pesanan>` disertai konfirmasi JavaScript: `onclick="return confirm('Apakah Anda yakin ingin menghapus pesanan ini?')"`.
* Pada `hapus.php`, baca parameter `$_GET['id']`, jalankan perintah `DELETE FROM tb_pesanan WHERE id_pesanan = ...`, lalu alihkan kembali ke `index.php` (`header("Location: index.php"); exit;`).

---

## IV. KODE RAW TEMPLATE TAMPILAN (SIAP SALIN)

Salin kode HTML/CSS di bawah ini ke `index.php` dan `tambah.php`, lalu lengkapi logika PHP-nya.

### 1. Template Daftar Pesanan (`index.php`)

```html
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Daftar Antrean Pesanan - Kopi Nusantara</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        body {
            background-color: #f7f5f0;
            color: #333333;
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
            border: 1px solid #e0d5c1;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
        }
        .header-title h2 {
            color: #4e342e;
            font-size: 22px;
            margin-bottom: 4px;
        }
        .header-title p {
            color: #795548;
            font-size: 13.5px;
        }
        .btn-add {
            background-color: #4e342e;
            color: #ffffff;
            text-decoration: none;
            padding: 10px 18px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            display: inline-block;
        }
        .btn-add:hover {
            background-color: #3e2723;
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
            border: 1px solid #e0d5c1;
        }
        .card-stat h4 {
            color: #8d6e63;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 6px;
        }
        .card-stat .value {
            font-size: 22px;
            font-weight: 700;
            color: #4e342e;
        }
        .table-responsive {
            background: #ffffff;
            border-radius: 10px;
            border: 1px solid #e0d5c1;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
            overflow-x: auto;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }
        thead {
            background-color: #efebe9;
        }
        th {
            padding: 13px 16px;
            font-size: 13px;
            font-weight: 700;
            color: #4e342e;
            border-bottom: 2px solid #d7ccc8;
        }
        td {
            padding: 13px 16px;
            font-size: 13.5px;
            color: #4e342e;
            border-bottom: 1px solid #f4efe6;
            vertical-align: middle;
        }
        tbody tr:hover {
            background-color: #faf8f5;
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
        .badge-selesai {
            background-color: #dcfce7;
            color: #166534;
            border: 1px solid #bbf7d0;
        }
        .link-delete {
            background-color: #fee2e2;
            color: #dc2626;
            border: 1px solid #fecaca;
            padding: 5px 12px;
            border-radius: 5px;
            font-size: 12.5px;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
        }
        .link-delete:hover {
            background-color: #fecaca;
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="header-section">
            <div class="header-title">
                <h2>Daftar Antrean Pesanan Meja</h2>
                <p>Pencatatan Pesanan Pelanggan — Kedai Kopi Nusantara</p>
            </div>
            <a href="tambah.php" class="btn-add">+ Catat Pesanan Baru</a>
        </div>

        <div class="summary-cards">
            <div class="card-stat">
                <h4>Total Pesanan Tercatat</h4>
                <div class="value">0 Pesanan</div>
            </div>
            <div class="card-stat">
                <h4>Pesanan Sedang Diproses</h4>
                <div class="value">0 Pesanan</div>
            </div>
        </div>

        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>No</th>
                        <th>No. Meja</th>
                        <th>Nama Pelanggan</th>
                        <th>Menu Pesanan</th>
                        <th>Jumlah</th>
                        <th>Status</th>
                        <th>Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- Ganti baris contoh ini dengan perulangan PHP (while) dari database -->
                    <tr>
                        <td>1</td>
                        <td><strong>M-01</strong></td>
                        <td>Nadia Kartika</td>
                        <td>Caramel Macchiato Ice</td>
                        <td>2 Porsi</td>
                        <td><span class="badge badge-diproses">Diproses</span></td>
                        <td>
                            <a href="hapus.php?id=1" class="link-delete" onclick="return confirm('Apakah Anda yakin ingin menghapus pesanan ini?')">Hapus</a>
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

### 2. Template Tambah Pesanan (`tambah.php`)

```html
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catat Pesanan Baru - Kopi Nusantara</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        body {
            background-color: #f7f5f0;
            color: #333333;
            padding: 35px 20px;
        }
        .form-card {
            max-width: 540px;
            margin: 0 auto;
            background: #ffffff;
            padding: 32px;
            border-radius: 12px;
            border: 1px solid #e0d5c1;
            box-shadow: 0 4px 16px rgba(0,0,0,0.06);
        }
        .form-header {
            margin-bottom: 22px;
            border-bottom: 1px solid #efebe9;
            padding-bottom: 14px;
        }
        .form-header h2 {
            color: #4e342e;
            font-size: 21px;
            margin-bottom: 4px;
        }
        .form-header p {
            color: #795548;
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
            color: #4e342e;
        }
        .form-control {
            width: 100%;
            padding: 10px 14px;
            border: 1.5px solid #d7ccc8;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
        }
        .form-control:focus {
            border-color: #6d4c41;
        }
        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 22px;
        }
        .btn-save {
            flex: 2;
            padding: 11px;
            background-color: #4e342e;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-save:hover {
            background-color: #3e2723;
        }
        .btn-back {
            flex: 1;
            padding: 11px;
            background-color: #efebe9;
            color: #5d4037;
            text-align: center;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
        }
        .btn-back:hover {
            background-color: #d7ccc8;
        }
    </style>
</head>
<body>

    <div class="form-card">
        <div class="form-header">
            <h2>Catat Pesanan Meja Baru</h2>
            <p>Masukkan data pelanggan dan menu yang dipesan ke daftar antrean</p>
        </div>

        <!-- Tampilkan blok ini hanya jika variabel $error tidak kosong -->
        <div class="alert-error">
            Pesan peringatan validasi ditampilkan di sini.
        </div>

        <form action="" method="POST">
            <div class="form-group">
                <label>Nama Pelanggan</label>
                <input type="text" name="nama_pelanggan" class="form-control" placeholder="Contoh: Andi Wijaya">
            </div>

            <div class="form-group">
                <label>Nomor Meja</label>
                <input type="text" name="no_meja" class="form-control" placeholder="Contoh: M-05">
            </div>

            <div class="form-group">
                <label>Menu Pesanan</label>
                <input type="text" name="menu_pesanan" class="form-control" placeholder="Contoh: Caramel Macchiato Ice">
            </div>

            <div class="form-group">
                <label>Jumlah Porsi</label>
                <input type="number" name="jumlah" class="form-control" placeholder="Contoh: 2">
            </div>

            <div class="btn-group">
                <a href="index.php" class="btn-back">Kembali</a>
                <button type="submit" name="simpan" class="btn-save">Simpan Pesanan</button>
            </div>
        </form>
    </div>

</body>
</html>
```

---

## V. PANDUAN PEMBAGIAN WAKTU & GIT COMMIT VIA TERMINAL (90 MENIT)

1. **Menit 0 – 30 (Setup, Database, & Koneksi):**
   - Import `database_pesanan.sql`, buat folder `REMEDIAL_WEB_XI_NIS_NAMA`, buat `koneksi.php`, salin `index.php` dan `tambah.php`, serta inisialisasi repo GitHub Public.
   - **Commit & Push 1:** `git commit -m "chore: setup proyek remedial web xi, database, koneksi, dan template"`
2. **Menit 30 – 60 (Tampil Data & Ringkasan):**
   - Tampilkan seluruh data `tb_pesanan` secara dinamis di `index.php` (urut terbaru, nomor urut, badge status `Diproses`/`Selesai`, serta 2 kartu ringkasan).
   - **Commit & Push 2:** `git commit -m "feat: tampil daftar antrean pesanan dan kartu ringkasan"`
3. **Menit 60 – 90 (Tambah, Validasi, Hapus, & Uji Coba):**
   - Implementasikan form `tambah.php` (validasi kosong & `jumlah > 0`, simpan status `'Diproses'`, redirect ke `index.php`) serta `hapus.php` dengan konfirmasi.
   - Uji semua alur di browser (`http://localhost/REMEDIAL_WEB_XI_NIS_NAMA/`) sebelum mengumpulkan tautan GitHub ke Portal Lab.
   - **Commit & Push 3:** `git commit -m "feat: implementasi tambah pesanan, validasi input, dan hapus data"`

---

## VI. RUBRIK PENILAIAN REMEDIAL (TOTAL: 100 POIN)

| Komponen Penilaian | Bobot | Indikator Keberhasilan |
| :--- | :---: | :--- |
| **1. Koneksi Database (`koneksi.php`)** | 15 Poin | Terhubung stabil ke `db_kopi_remedial_web` tanpa error dan digunakan pada seluruh berkas PHP. |
| **2. Tampil Data & Ringkasan (`index.php`)** | 35 Poin | Data `tb_pesanan` tampil dinamis urut terbaru, nomor urut otomatis, badge status sesuai (`Diproses`/`Selesai`), dan 2 kartu ringkasan akurat. |
| **3. Tambah Data & Validasi (`tambah.php`)** | 30 Poin | Validasi field kosong dan `jumlah > 0` berjalan di `.alert-error`, data tersimpan dengan status `'Diproses'`, lalu redirect ke `index.php`. |
| **4. Hapus Data & Disiplin Git (`hapus.php`)** | 20 Poin | Tombol Hapus memunculkan konfirmasi dan menghapus baris terpilih dari MySQL (15 Poin), ditambah minimal 3 commit & push berkala di repositori GitHub Public (5 Poin). |
