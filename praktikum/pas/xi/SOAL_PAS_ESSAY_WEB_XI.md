# SOAL PENILAIAN AKHIR SEMESTER (PAS) - ESSAY
**Mata Pelajaran:** Pemrograman Web (PHP Native) | **Kelas:** XI RPL / PPLG  
**Alokasi Waktu:** 60 Menit | **Sifat:** Terbuka Logika / Tutup Buku

---

## I. PETUNJUK PENGERJAAN
1. Tuliskan Nama Lengkap, NIS, dan Kelas pada lembar jawaban Anda.
2. Gunakan **Tabel 1** dan **Tabel 2** di bawah sebagai acuan variabel dan database.
3. Tuliskan sintaksis kode PHP secara rapi, jelas, dan terstruktur.

---

## II. TABEL ACUAN SISTEM KEDAI KOPI

**Tabel 1: Entitas Menu Katalog (`tb_menu`)**
| Kolom | Tipe & Aturan | Keterangan Data |
| :--- | :--- | :--- |
| `id_menu` | INT AUTO_INCREMENT PK | ID unik menu sajian |
| `kode_menu` | VARCHAR(20) UNIQUE | Kode item (contoh: `'CF-001'`) |
| `nama_menu` | VARCHAR(100) NOT NULL | Nama sajian menu |
| `kategori` | ENUM('Kopi','Non-Kopi','Makanan') | Golongan produk |
| `harga` | INT NOT NULL | Harga normal dalam Rupiah |
| `status_promo` | ENUM('Ya','Tidak') | Status keikutsertaan promo (Default: `'Tidak'`) |

**Tabel 2: Field Input Form Registrasi Member (`register.php`)**
| Atribut Name | Elemen Input HTML | Keterangan Validasi |
| :--- | :--- | :--- |
| `nama_lengkap` | `<input type="text" name="nama_lengkap">` | Nama lengkap pendaftar |
| `email` | `<input type="email" name="email">` | Format email valid & wajib diisi |
| `password` | `<input type="password" name="password">` | Kata sandi akun (min. 6 karakter) |
| `konfirmasi_password` | `<input type="password" name="konfirmasi_password">` | Wajib sama dengan `password` |

---

## III. BUTIR SOAL ESSAY

### A. Jawablah seluruh pertanyaan uraian berikut secara tepat dan ringkas:

1. Pada aplikasi kedai kopi, halaman dashboard tidak boleh diakses oleh tamu yang belum login. Jelaskan fungsi `session_start()`, fungsi `$_SESSION`, serta tulis potongan kode pemeriksaan `if` untuk mengalihkan (*redirect*) pengguna yang belum login ke `login.php` menggunakan `header()`!

2. Berdasarkan **Tabel 2 (Form Registrasi Member)**, sistem wajib memvalidasi data masukan di sisi server. Tuliskan potongan kode `if-else` PHP untuk:
   a. Memastikan `email` dan `password` tidak boleh kosong (`empty()`).
   b. Memastikan `password` persis sama dengan `konfirmasi_password`.
   c. Mengisi variabel `$pesan` jika validasi di atas tidak terpenuhi.

3. Berdasarkan **Tabel 1 (`tb_menu`)**, data ditampilkan ke tabel HTML pada `index.php`. Jelaskan fungsi perulangan `while ($row = mysqli_fetch_assoc($query))`, serta tuliskan contoh kode loop PHP untuk menampilkan baris tabel `<tr><td>...</td></tr>` yang mencetak nama menu beserta penomoran urut otomatis menggunakan `$no++`!

4. Berdasarkan kolom `harga` dan `status_promo` pada **Tabel 1 (`tb_menu`)**, jika `status_promo == 'Ya'`, menu mendapat diskon 10% dari kolom `harga`. Jika tidak, harga tetap normal. Tuliskan kode percabangan PHP untuk:
   a. Menghitung nilai variabel `$harga_akhir`.
   b. Menentukan teks badge: bernilai **"Promo 10%"** atau **"Reguler"**.

5. Berdasarkan **Tabel 1 (`tb_menu`)**, ketika tombol **Hapus** pada baris menu diklik:
   a. Jelaskan bagaimana `id_menu` dikirim lewat URL menggunakan metode `GET`.
   b. Tuliskan kueri SQL dasar `DELETE FROM` untuk menghapus menu berdasar ID tersebut.
   c. Tuliskan perintah `header()` untuk mengembalikan halaman ke `index.php`.

---

## IV. PEDOMAN PENSKORAN & KUNCI JAWABAN (GURU)

| No | Kriteria Kunci Jawaban | Skor |
| :---: | :--- | :---: |
| **1** | - `session_start()`: Memulai/melanjutkan sesi server.<br>- `$_SESSION`: Menyimpan state login pengguna.<br>- Kode: `if (!isset($_SESSION['login'])) { header("Location: login.php"); exit(); }` | 20 |
| **2** | `if (empty($_POST['email']) \|\| empty($_POST['password'])) { $pesan = "Semua field wajib diisi !"; } else if ($_POST['password'] !== $_POST['konfirmasi_password']) { $pesan = "Konfirmasi kata sandi tidak cocok !"; }` | 20 |
| **3** | - `mysqli_fetch_assoc`: Mengambil baris data menjadi array asosiatif.<br>- Loop: `$no = 1; while ($row = mysqli_fetch_assoc($q)) { echo "<tr><td>".$no++."</td><td>".$row['nama_menu']."</td></tr>"; }` | 20 |
| **4** | `if ($row['status_promo'] == 'Ya') { $harga_akhir = $row['harga'] * 0.90; $badge = "Promo 10%"; } else { $harga_akhir = $row['harga']; $badge = "Reguler"; }` | 20 |
| **5** | a. Dikirim via URL query parameter: `hapus.php?id=...`, ditangkap via `$_GET['id']`.<br>b. `DELETE FROM tb_menu WHERE id_menu = '$id';`<br>c. `header("Location: index.php"); exit();` | 20 |
| **TOT** | **Skor Maksimum Kumulatif** | **100** |
