# LEMBAR SOAL UJIAN REMEDIAL PRAKTIKUM (PEMROGRAMAN WEB LARAVEL)

**Mata Pelajaran:** Pemrograman Web dan Perangkat Bergerak  
**Kelas:** XII RPL / PPLG  
**Materi Uji:** Pengelolaan Data Sederhana — Tampil, Tambah, & Hapus (Framework Laravel)  
**Studi Kasus:** Daftar Vitamin & Suplemen "Apotek FarmaMedika"  
**Alokasi Waktu:** 90 Menit (1,5 Jam)

---

## I. INSTRUKSI UMUM

1. **Unduh Starter Pack Laravel (base_app.zip):** Untuk mempermudah pengerjaan tanpa perlu menginstal Laravel dari awal, unduh berkas template dasar:
   👉 **[Unduh Starter Laravel (base_app.zip)](index.php?action=download_base_app)** *(atau via tautan langsung: `xii/base_app.zip`)*.  
   Ekstrak arsip zip tersebut ke folder kerja Anda (`c:\xampp\htdocs\` atau folder praktikum) dan ubah nama folder proyek menjadi: `REMEDIAL_LARAVEL_NIS_NAMA`.
2. Salin template antarmuka Blade yang telah disediakan pada bagian **IV. KODE RAW BLADE TEMPLATE** ke dalam folder `resources/views/` (`index.blade.php` dan `tambah.blade.php`).
3. Hubungkan konfigurasi file `.env` proyek Laravel Anda ke basis data MySQL `db_apotek_vitamin`.
4. Paket remedial ini **lebih ringkas** daripada Praktikum 1 & 2:
   - **Tanpa** sistem login/register & middleware.
   - **Tanpa** halaman edit/ubah data.
   - **Tanpa** perhitungan diskon atau akumulasi valuasi harga.
   - Cukup mengimplementasikan **3 fitur utama** pada 1 tabel tunggal (`tb_vitamin`): **Tampil Data**, **Tambah Data**, dan **Hapus Data**.
5. Hubungkan proyek lokal Anda ke repositori GitHub pribadi yang berstatus **Public** dan kirimkan tautannya di Portal Lab sebelum waktu ujian berakhir.

### Panduan Alokasi Waktu Pengerjaan (Total 90 Menit / 1,5 Jam)

| Rentang Waktu | Durasi | Target Pengerjaan yang Disarankan |
| :--- | :---: | :--- |
| **Menit 0 – 15** | 15 Menit | Ekstrak `base_app.zip`, import `database_vitamin.sql` ke MySQL, atur `.env`, dan uji `php artisan serve`. |
| **Menit 15 – 40** | 25 Menit | Buat Model `Vitamin`, Controller `VitaminController`, dan 4 buah rute di `routes/web.php`. |
| **Menit 40 – 70** | 30 Menit | Salin template Blade (`index.blade.php` & `tambah.blade.php`), lalu lengkapi logika tampil data, tambah data, validasi, dan hapus data. |
| **Menit 70 – 80** | 10 Menit | Uji seluruh fitur di browser (tampil tabel, validasi kosong/stok, tambah data baru, hapus dengan konfirmasi). |
| **Menit 80 – 90** | 10 Menit | Lakukan `git commit` dan `git push` ke GitHub Publik, lalu kumpulkan tautan repositori di Portal Lab. |

---

## II. DATA DUMMY

Import skrip basis data `database_vitamin.sql` ke dalam MySQL (phpMyAdmin / terminal MySQL).

**Nama Database:** `db_apotek_vitamin`  
**Nama Tabel:** `tb_vitamin`

### Struktur Tabel `tb_vitamin`:

| Nama Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id` | INT (Auto Increment, Primary Key) | ID unik vitamin (standar Laravel) |
| `nama_vitamin` | VARCHAR(100) | Nama produk vitamin / suplemen |
| `jenis` | ENUM('Vitamin', 'Mineral', 'Herbal') | Kategori jenis produk |
| `stok` | INT | Jumlah stok tersedia |
| `created_at` | TIMESTAMP | Waktu pembuatan data |
| `updated_at` | TIMESTAMP | Waktu pembaruan data |

### Data Awal Pengujian:

| ID | Nama Vitamin | Jenis | Stok |
| :---: | :--- | :--- | :---: |
| `1` | Vitamin C 500mg Tablet | Vitamin | `120` |
| `2` | Zinc 20mg Kaplet | Mineral | `75` |
| `3` | Ekstrak Kunyit Curcuma | Herbal | `40` |
| `4` | Vitamin D3 1000 IU | Vitamin | `60` |

---

## III. PETUNJUK SOAL

### 1. Konfigurasi Model & Rute (`app/Models/Vitamin.php` & `routes/web.php`)

* Buat Model `Vitamin` yang terhubung ke tabel `tb_vitamin` (`protected $table = 'tb_vitamin';`).
* Daftarkan kolom yang boleh diisi secara massal (`protected $fillable = ['nama_vitamin', 'jenis', 'stok'];`).
* Siapkan 4 rute pada `routes/web.php` yang mengarah ke `VitaminController`:
  * `GET /vitamin` → menampilkan halaman daftar vitamin.
  * `GET /vitamin/tambah` → menampilkan halaman formulir tambah vitamin.
  * `POST /vitamin/simpan` → memproses penyimpanan data vitamin baru.
  * `POST /vitamin/hapus/{id}` → memproses penghapusan data vitamin berdasarkan `id`.

---

### 2. Halaman Daftar Vitamin (`index.blade.php`)

Membuat halaman utama daftar vitamin mengacu pada template `index.blade.php`:

* Menampilkan seluruh data dari tabel `tb_vitamin` yang diurutkan dari data paling baru (`latest('id')` atau `orderBy('id', 'desc')`).
* Menampilkan nomor urut otomatis (`1, 2, 3, ...`) pada kolom **No** menggunakan `{{ $loop->iteration }}`.
* Menampilkan **1 kartu ringkasan** di atas tabel berisi total jumlah item vitamin yang terdaftar (`{{ count($daftar_vitamin) }} Item`).
* Menampilkan kotak notifikasi sukses (`session('sukses')`) apabila terdapat pesan dari proses tambah atau hapus data.

---

### 3. Halaman Tambah Vitamin (`tambah.blade.php`)

Membuat form tambah data mengacu pada template `tambah.blade.php` yang memiliki 3 kolom input (`nama_vitamin`, `jenis`, dan `stok`):

* Jangan lupa menyertakan direktif `@csrf` di dalam tag `<form>` agar pengiriman data tidak terkena error *419 Page Expired*.
* Lakukan validasi input di controller menggunakan `$request->validate(...)` dengan aturan:
  * `nama_vitamin`: wajib diisi (`required`).
  * `jenis`: wajib diisi (`required`).
  * `stok`: wajib diisi, berupa angka bulat, dan minimal `1` (`required|integer|min:1`).
* Apabila ada input yang tidak sesuai validasi, tampilkan pesan error di atas form (misalnya _"Semua kolom wajib diisi dan stok minimal 1 !"_ atau menggunakan `@if ($errors->any())`).
* Jika validasi lolos dan data berhasil disimpan ke database, arahkan pengguna kembali ke `/vitamin` disertai pesan sukses: _"Data vitamin berhasil ditambahkan !"_.

---

### 4. Hapus Data Vitamin

* Setiap baris data pada tabel di `index.blade.php` memiliki form tombol **Hapus** yang mengarah ke `/vitamin/hapus/{id}` dengan metode `POST` (jangan lupa sertakan `@csrf` di dalam form hapus).
* Ketika tombol **Hapus** diklik, muncul dialog konfirmasi browser *"Apakah Anda yakin ingin menghapus data vitamin ini?"*.
* Jika pengguna menyetujui, controller mencari data berdasarkan `$id`, menghapusnya dari tabel `tb_vitamin`, lalu mengarahkan pengguna kembali ke `/vitamin` disertai pesan sukses: _"Data vitamin berhasil dihapus !"_.

---

## IV. KODE RAW BLADE TEMPLATE (SIAP SALIN)

Siswa dapat langsung menyalin kode Blade template di bawah ini ke dalam direktori `resources/views/` proyek Laravel masing-masing, lalu mengganti bagian statisnya dengan sintaks Blade (`@foreach`, `@csrf`, `session`, dsb.).

### 1. Template Daftar Vitamin (`resources/views/index.blade.php`)

```html
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Daftar Vitamin - Apotek FarmaMedika</title>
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
            max-width: 920px;
            margin: 0 auto;
        }
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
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
            transition: background-color 0.2s;
            display: inline-block;
        }
        .btn-add:hover {
            background-color: #14532d;
        }
        .alert-success {
            background-color: #ecfdf5;
            color: #065f46;
            border: 1px solid #a7f3d0;
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13.5px;
            margin-bottom: 18px;
        }
        .summary-card {
            background: #ffffff;
            padding: 18px 22px;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .summary-card h4 {
            color: #64748b;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .summary-card .value {
            font-size: 22px;
            font-weight: 700;
            color: #166534;
        }
        .table-responsive {
            background: #ffffff;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.03);
            overflow: hidden;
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
            padding: 14px 18px;
            font-size: 13px;
            font-weight: 700;
            color: #334155;
            border-bottom: 2px solid #cbd5e1;
        }
        td {
            padding: 14px 18px;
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
            background-color: #dcfce7;
            color: #166534;
        }
        .btn-delete {
            color: #dc2626;
            background: none;
            border: none;
            font-weight: 600;
            font-size: 13px;
            cursor: pointer;
            padding: 0;
        }
        .btn-delete:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="header-section">
            <div class="header-title">
                <h2>Daftar Vitamin & Suplemen</h2>
                <p>Pengelolaan data stok vitamin Apotek FarmaMedika</p>
            </div>
            <a href="/vitamin/tambah" class="btn-add">+ Tambah Vitamin</a>
        </div>

        <!-- Tampilkan pesan sukses dari session di sini jika ada -->
        <!-- Contoh: <div class="alert-success">Data vitamin berhasil ditambahkan !</div> -->

        <div class="summary-card">
            <h4>Total Item Vitamin Terdaftar</h4>
            <div class="value">0 Item</div>
        </div>

        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Nama Vitamin</th>
                        <th>Jenis</th>
                        <th>Stok</th>
                        <th>Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>1</td>
                        <td><strong>Vitamin C 500mg Tablet</strong></td>
                        <td><span class="badge">Vitamin</span></td>
                        <td>120</td>
                        <td>
                            <form action="/vitamin/hapus/1" method="POST" onsubmit="return confirm('Apakah Anda yakin ingin menghapus data vitamin ini?')">
                                <button type="submit" class="btn-delete">Hapus</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td><strong>Zinc 20mg Kaplet</strong></td>
                        <td><span class="badge">Mineral</span></td>
                        <td>75</td>
                        <td>
                            <form action="/vitamin/hapus/2" method="POST" onsubmit="return confirm('Apakah Anda yakin ingin menghapus data vitamin ini?')">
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

### 2. Template Tambah Vitamin (`resources/views/tambah.blade.php`)

```html
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tambah Vitamin - Apotek FarmaMedika</title>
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
            padding: 40px 20px;
        }
        .form-card {
            max-width: 500px;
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
            background-color: #fef2f2;
            color: #991b1b;
            border: 1px solid #fecaca;
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 18px;
        }
        .form-group {
            margin-bottom: 18px;
        }
        .form-group label {
            display: block;
            margin-bottom: 7px;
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
            transition: border-color 0.2s;
        }
        .form-control:focus {
            border-color: #16a34a;
        }
        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 24px;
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
            transition: background-color 0.2s;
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
            transition: background-color 0.2s;
        }
        .btn-back:hover {
            background-color: #e2e8f0;
        }
    </style>
</head>
<body>

    <div class="form-card">
        <div class="form-header">
            <h2>Tambah Data Vitamin</h2>
            <p>Isi data vitamin baru yang tersedia di Apotek FarmaMedika</p>
        </div>

        <!-- Tampilkan pesan error validasi di sini jika ada -->

        <form action="/vitamin/simpan" method="POST">
            <div class="form-group">
                <label>Nama Vitamin</label>
                <input type="text" name="nama_vitamin" class="form-control" placeholder="Contoh: Vitamin E 400 IU">
            </div>

            <div class="form-group">
                <label>Jenis</label>
                <select name="jenis" class="form-control">
                    <option value="">-- Pilih Jenis --</option>
                    <option value="Vitamin">Vitamin</option>
                    <option value="Mineral">Mineral</option>
                    <option value="Herbal">Herbal</option>
                </select>
            </div>

            <div class="form-group">
                <label>Stok</label>
                <input type="number" name="stok" class="form-control" placeholder="Contoh: 50">
            </div>

            <div class="btn-group">
                <button type="submit" class="btn-save">Simpan Data</button>
                <a href="/vitamin" class="btn-back">Batal</a>
            </div>
        </form>
    </div>

</body>
</html>
```

---

## V. KETENTUAN VERSION CONTROL (GIT & GITHUB) & PENGUMPULAN

1. Pastikan proyek Laravel Anda sudah di-push ke repositori GitHub pribadi berstatus **Public**.
2. Selama ujian remedial berdurasi **90 menit**, lakukan `git commit` dan `git push` minimal **2 kali** (misalnya setelah selesai konfigurasi database/model dan setelah seluruh fitur tampil-tambah-hapus berjalan).
3. Gunakan pesan commit yang jelas dan relevan, contohnya:
   * `git commit -m "feat: konfigurasi database, model Vitamin, dan routing dasar"`
   * `git commit -m "feat: implementasi tampil, tambah, validasi, dan hapus data vitamin"`
4. Kumpulkan tautan repositori GitHub Anda ke Portal Lab sebelum sesi remedial ditutup oleh guru penguji.
