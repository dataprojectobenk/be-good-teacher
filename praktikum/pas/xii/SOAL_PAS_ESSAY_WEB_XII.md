# SOAL PENILAIAN AKHIR SEMESTER (PAS) - ESSAY
**Mata Pelajaran:** Pemrograman Web (Laravel) | **Kelas:** XII RPL / PPLG  
**Alokasi Waktu:** 60 Menit | **Sifat:** Terbuka Logika / Tutup Buku

---

## I. PETUNJUK PENGERJAAN
1. Tuliskan Nama Lengkap, NIS, dan Kelas pada lembar jawaban Anda.
2. Gunakan **Tabel 1** dan **Tabel 2** di bawah sebagai acuan struktur model dan form.
3. Tuliskan sintaksis kode framework Laravel secara rapi, jelas, dan terstruktur.

---

## II. TABEL ACUAN SISTEM FARMASI & APOTEK

**Tabel 1: Skema Model & Migration Obat (`tb_obat`)**
| Kolom | Tipe & Aturan | Keterangan Data |
| :--- | :--- | :--- |
| `id` | BIGINT UNSIGNED PK AUTO_INC | Identifier unik produk obat |
| `kode_obat` | VARCHAR(25) UNIQUE | Barcode / SKU obat (contoh: `'OBT-001'`) |
| `nama_obat` | VARCHAR(120) NOT NULL | Nama paten obat / suplemen |
| `golongan` | ENUM('Bebas','Terbatas','Keras') | Kategori resep obat |
| `stok` | INT NOT NULL | Sisa stok fisik di rak farmasi |
| `harga` | DECIMAL(12,2) NOT NULL | Harga jual satuan |
| `status_promo` | ENUM('Ya','Tidak') | Penanda potongan harga promo (Default: `'Tidak'`) |

**Tabel 2: Field Input Form Registrasi Pasien (`register.blade.php`)**
| Atribut Name | Elemen Input HTML | Keterangan Validasi |
| :--- | :--- | :--- |
| `nama_lengkap` | `<input type="text" name="nama_lengkap">` | Nama lengkap pasien / pembeli |
| `email` | `<input type="email" name="email">` | Akun email aktif & unik |
| `password` | `<input type="password" name="password">` | Kata sandi (min. 6 karakter) |
| `password_confirmation` | `<input type="password" name="password_confirmation">` | Konfirmasi sandi (`confirmed`) |

---

## III. BUTIR SOAL ESSAY

### A. Jawablah seluruh pertanyaan uraian berikut secara tepat dan ringkas:

1. Pada portal apotek, rute dashboard operasional (`/dashboard`) harus diproteksi.
   a. Jelaskan peranan middleware autentikasi `auth` dalam arsitektur rute Laravel.
   b. Tuliskan satu baris kode di `routes/web.php` untuk memproteksi rute `/dashboard` menggunakan `[DashboardController::class, 'index']` dan middleware `auth`!

2. Berdasarkan **Tabel 2 (Form Registrasi Pasien)**, sistem memvalidasi masukan controller. Tuliskan potongan kode method `$request->validate([...])` untuk aturan:
   a. `nama_lengkap`: Wajib diisi (*required*).
   b. `email`: Wajib diisi, format email valid, dan unik di tabel `tb_pasien`.
   c. `password`: Wajib diisi, minimal 6 karakter, dan terkonfirmasi (*confirmed*).

3. Berdasarkan **Tabel 1 (`tb_obat`)**, data obat dikirim via variabel `$daftar_obat`. Tuliskan contoh perulangan Blade menggunakan `@foreach ($daftar_obat as $obat)` untuk menampilkan baris tabel `<tr><td>...</td></tr>` yang mencetak nama obat beserta nomor urut otomatis menggunakan variabel bawaan Blade `$loop->iteration`!

4. Berdasarkan kolom `harga` dan `status_promo` pada **Tabel 1 (`tb_obat`)**, jika `status_promo == 'Ya'`, obat mendapat diskon 10% dari kolom `harga`. Jika tidak, harga tetap normal. Tuliskan sintaksis Blade (`@if ... @else ... @endif`) untuk:
   a. Menampilkan harga akhir setelah diskon 10%.
   b. Menampilkan label badge bertuliskan **"Promo 10%"** atau **"Reguler"**.

5. Berdasarkan **Tabel 1 (`tb_obat`)**, ketika staf apotek menghapus baris data obat:
   a. Jelaskan fungsi dari direktif keamanan `@csrf` yang wajib disertakan pada formulir di Laravel.
   b. Tuliskan perintah Eloquent pada controller untuk menghapus data obat berdasarkan `$id` menggunakan method `delete()` dan mengembalikan tampilan (*redirect*) ke `route('obat.index')` dengan pesan kilat (*flash message*) sukses!

---

## IV. PEDOMAN PENSKORAN & KUNCI JAWABAN (GURU)

| No | Kriteria Kunci Jawaban | Skor |
| :---: | :--- | :---: |
| **1** | a. Middleware `auth` memverifikasi status login user sebelum mengakses controller.<br>b. `Route::get('/dashboard', [DashboardController::class, 'index'])->middleware('auth');` | 20 |
| **2** | `$request->validate(['nama_lengkap' => 'required', 'email' => 'required\|email\|unique:tb_pasien,email', 'password' => 'required\|min:6\|confirmed']);` | 20 |
| **3** | `@foreach ($daftar_obat as $obat) <tr><td>{{ $loop->iteration }}</td><td>{{ $obat->nama_obat }}</td></tr> @endforeach`<br>(`$loop->iteration` otomatis menghasilkan nomor urut mulai dari 1). | 20 |
| **4** | `@if ($obat->status_promo == 'Ya') <span class="badge">Promo 10%</span> Rp {{ number_format($obat->harga * 0.90, 0, ',', '.') }} @else <span class="badge">Reguler</span> Rp {{ number_format($obat->harga, 0, ',', '.') }} @endif` | 20 |
| **5** | a. Direktif `@csrf` menghasilkan token tersembunyi untuk mencegah serangan pemalsuan request lintas situs (*Cross-Site Request Forgery*).<br>b. `$obat = Obat::find($id); $obat->delete(); return redirect()->route('obat.index')->with('sukses', 'Data obat berhasil dihapus !');` | 20 |
| **TOT** | **Skor Maksimum Kumulatif** | **100** |
