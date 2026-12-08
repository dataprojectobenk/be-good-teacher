# LEMBAR SOAL UJIAN REMEDIAL KEDUA PRAKTIKUM (PEMROGRAMAN DESKTOP C# WINFORMS)

**Mata Pelajaran:** Pemrograman Desktop (PBGTM)  
**Kelas:** XII RPL / PPLG  
**Kategori / Sesi:** Remedial 2 (Remedial Lanjutan) — Desktop C# Windows Forms  
**Materi Uji:** Koneksi MySQL, Validasi Input WinForms, Tampil Data (`DataGridView`), Tambah Data (`INSERT`), Hapus Data (`DELETE`), Pencarian Sederhana, & Ringkasan Otomatis (1 Tabel)  
**Studi Kasus:** Sistem Antrean Order Laundry — "Laundry BersihKilat"  
**Alokasi Waktu:** 90 Menit (1,5 Jam)  
**Target KKM:** 75 / 100

---

## I. INSTRUKSI UMUM

1. **Pembuatan Proyek Visual Studio:**  
   Buat solusi proyek baru pada Visual Studio tipe **Windows Forms App (.NET Framework / .NET)** dengan nama proyek:  
   `REMEDIAL2_DESKTOP_XII_NIS_NAMA` *(contoh: `REMEDIAL2_DESKTOP_XII_242507005_AZRIL`)*.
2. **Paket Konektor MySQL:**  
   Pastikan library **`MySql.Data`** sudah terpasang pada proyek melalui **NuGet Package Manager** (atau referensi `MySql.Data.dll`), dan impor namespace `using MySql.Data.MySqlClient;` di baris atas kode form.
3. **Konfigurasi Database:**  
   Import/jalankan skrip **`database_laundry.sql`** ke MySQL/MariaDB XAMPP (`127.0.0.1:3306`) agar basis data **`db_laundry_remedial2`** dan tabel **`tb_order_laundry`** beserta 5 data awalnya tersedia.
4. **Ruang Lingkup Disederhanakan (Fokus Ketuntasan 90 Menit):**  
   Pada ujian remedial kedua ini **TIDAK ADA** fitur Register, Login, proteksi multi-form, maupun fitur Edit/Update. Anda cukup membangun **1 Form Utama** (`FormLaundry`) yang terhubung stabil ke tabel `tb_order_laundry`.
5. **Pengumpulan via GitHub:**  
   Unggah proyek ke repositori GitHub pribadi berstatus **Public** menggunakan panduan Terminal pada Bagian V, lakukan **minimal 3 kali commit & push berkala setiap 30 menit**, lalu kumpulkan URL repositori pada Portal Lab.

---

## II. STRUKTUR DATABASE & DATA DUMMY

Unduh atau salin isi berkas `database_laundry.sql` dan jalankan di **phpMyAdmin** (tab SQL) atau **MySQL Client**:

**Nama Database:** `db_laundry_remedial2`  
**Nama Tabel:** `tb_order_laundry`

### Struktur Tabel `tb_order_laundry`

| Nama Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id_order` | `INT` (Auto Increment, Primary Key) | ID unik order |
| `kode_order` | `VARCHAR(20)` (Not Null, Unique) | Kode order laundry (misal `LDR-006`) |
| `nama_pelanggan` | `VARCHAR(100)` (Not Null) | Nama lengkap pelanggan |
| `jenis_layanan` | `VARCHAR(80)` (Not Null) | Jenis layanan cuci / setrika |
| `berat_kg` | `INT` (Not Null) | Berat cucian dalam kilogram |
| `total_biaya` | `INT` (Not Null) | Total biaya order dalam Rupiah |
| `status_cucian` | `ENUM('Proses', 'Selesai')` | Status pengerjaan cucian (default: `'Proses'`) |
| `created_at` | `TIMESTAMP` | Waktu pencatatan order |

### Data Awal untuk Pengujian (5 Baris)

| Kode Order | Nama Pelanggan | Jenis Layanan | Berat (Kg) | Total Biaya | Status Cucian | Penanda Visual Baris |
| :--- | :--- | :--- | :---: | :---: | :--- | :--- |
| `LDR-001` | Rina Safitri | Cuci Komplit Express | 3 | Rp 24.000 | Proses | **Warna Latar Kuning Lembut** |
| `LDR-002` | Dani Pratama | Cuci Kering Lipat | 4 | Rp 20.000 | Selesai | Normal (Putih) |
| `LDR-003` | Siti Rahma | Setrika Saja | 5 | Rp 25.000 | Proses | **Warna Latar Kuning Lembut** |
| `LDR-004` | Budi Santoso | Cuci Bedcover | 2 | Rp 35.000 | Selesai | Normal (Putih) |
| `LDR-005` | Nadia Putri | Cuci Komplit Reguler | 6 | Rp 36.000 | Proses | **Warna Latar Kuning Lembut** |

* **Ringkasan Awal yang Diharapkan:** Total Order = **5 Order**, Total Pendapatan = **Rp 140.000**.

### Panduan Pengingat Sintaks C# & MySQL (Anti-Typo)

Agar kesalahan teknis pada praktikum sebelumnya tidak terulang, perhatikan 4 pola dasar berikut:

```csharp
// 1. Format Connection String MySQL XAMPP yang benar (pakai titik koma ';', bukan koma ','):
string connStr = "server=localhost;port=3306;user=root;password=;database=db_laundry_remedial2;";

// 2. Selalu gunakan properti .Text saat membaca/memvalidasi TextBox (BUKAN nama objek TextBox-nya):
if (string.IsNullOrWhiteSpace(txtKodeOrder.Text)) { /* munculkan peringatan */ }

// 3. Gunakan Parameter '@' untuk mencegah error sintaks tanda kutip & SQL Injection:
string sql = "INSERT INTO tb_order_laundry (kode_order, nama_pelanggan) VALUES (@kode, @pelanggan)";
MySqlCommand cmd = new MySqlCommand(sql, conn); // argumen ke-2 adalah objek MySqlConnection, bukan connStr
cmd.Parameters.AddWithValue("@kode", txtKodeOrder.Text.Trim());
cmd.Parameters.AddWithValue("@pelanggan", txtNamaPelanggan.Text.Trim());

// 4. Perbedaan ExecuteReader() vs ExecuteNonQuery():
// - SELECT -> pakai cmd.ExecuteReader() lalu baca dengan while (reader.Read())
// - INSERT / DELETE -> pakai cmd.ExecuteNonQuery()
```

---

## III. ACUAN KOMPONEN ANTARMUKA (`FormLaundry`)

Susun seluruh komponen berikut secara rapi dan proporsional pada **1 Form (`FormLaundry`)**:

| Nama Kontrol (Saran) | Jenis Kontrol | Fungsi pada Form |
| :--- | :--- | :--- |
| `txtKodeOrder` | `TextBox` | Input kode order (contoh: `LDR-006`) |
| `txtNamaPelanggan` | `TextBox` | Input nama lengkap pelanggan |
| `txtJenisLayanan` | `TextBox` | Input jenis layanan (atau `ComboBox` pilihan layanan) |
| `txtBerat` | `TextBox` | Input berat cucian dalam Kg (angka bulat) |
| `txtTotalBiaya` | `TextBox` | Input total biaya order dalam Rupiah (angka bulat) |
| `btnSimpan` | `Button` | Menyimpan data order baru ke MySQL |
| `btnHapus` | `Button` | Menghapus baris order yang dipilih di tabel |
| `btnBersihkan` | `Button` | Mengosongkan seluruh field input dan reset pilihan |
| `txtCari` | `TextBox` | Kata kunci pencarian berdasarkan nama pelanggan / kode order |
| `btnCari` & `btnReset` | `Button` | Menjalankan pencarian data & menampilkan ulang semua data |
| `dgvLaundry` | `DataGridView` | Menampilkan daftar seluruh order dari `tb_order_laundry` |
| `lblTotalOrder` | `Label` | Menampilkan jumlah total order yang tampil di tabel |
| `lblTotalPendapatan` | `Label` | Menampilkan akumulasi nominal `total_biaya` seluruh order |

---

## IV. PETUNJUK SOAL & SPESIFIKASI FITUR

### 1. Tampil Data (`DataGridView`), Penanda Status, & Ringkasan Otomatis
* Saat `FormLaundry` pertama kali dibuka (`Form_Load`), aplikasi otomatis mengambil seluruh data dari `tb_order_laundry` (diurutkan dari `id_order DESC` atau terbaru di atas) dan menampilkannya ke `dgvLaundry`.
* Kolom yang wajib tampil pada `dgvLaundry`: `id_order` (boleh disembunyikan dengan `Visible = false` atau ditampilkan), `kode_order`, `nama_pelanggan`, `jenis_layanan`, `berat_kg`, `total_biaya`, dan `status_cucian`.
* **Penanda Visual Status:**
  * Jika nilai kolom `status_cucian` adalah `"Proses"`, ubah warna latar belakang baris pada `dgvLaundry` menjadi kuning lembut (`Color.LightYellow`).
  * Jika `"Selesai"`, gunakan warna latar standar (`Color.White`).
* **Label Ringkasan Otomatis:**
  * `lblTotalOrder` menampilkan total baris data order (contoh: `Total Order: 5 Data`).
  * `lblTotalPendapatan` menampilkan total penjumlahan kolom `total_biaya` (contoh: `Total Pendapatan: Rp 140.000`).

### 2. Tambah Data Order Baru & Validasi Input
* Ketika tombol **Simpan** (`btnSimpan`) diklik:
  * Periksa seluruh field input (`txtKodeOrder`, `txtNamaPelanggan`, `txtJenisLayanan`, `txtBerat`, `txtTotalBiaya`). Apabila ada yang kosong, tampilkan warning: *"Semua field wajib diisi !"*.
  * Pastikan `txtBerat` dan `txtTotalBiaya` berisi angka valid menggunakan `int.TryParse(...)` serta bernilai **lebih dari 0**. Apabila tidak valid, tampilkan warning: *"Berat dan total biaya harus berupa angka lebih dari 0 !"*.
  * Periksa keunikan `kode_order` di `tb_order_laundry` (atau tangani `MySqlException` nomor duplikat `1062`). Jika kode order sudah terdaftar, tampilkan warning: *"Kode order sudah terdaftar !"*.
  * Jika seluruh validasi lolos, simpan data ke `tb_order_laundry` dengan nilai `status_cucian` otomatis diisi **`'Proses'`**.
  * Munculkan pesan informasi: *"Data order berhasil ditambahkan !"*, bersihkan seluruh kotak input, serta perbarui `dgvLaundry` dan label ringkasan secara otomatis.

### 3. Hapus Data Order Terpilih
* Ketika salah satu baris pada `dgvLaundry` diklik (`CellClick`, pastikan memakai `if (e.RowIndex >= 0)`), simpan `id_order` dan `kode_order` dari baris yang dipilih ke variabel penampung pada form.
* Apabila tombol **Hapus** (`btnHapus`) diklik saat belum ada baris data yang dipilih, tampilkan warning: *"Pilih data order yang ingin dihapus terlebih dahulu !"*.
* Jika sudah ada baris yang dipilih, tampilkan kotak dialog konfirmasi `MessageBoxButtons.YesNo` dengan pesan: *"Apakah Anda yakin ingin menghapus order ini ?"*.
* Jika pengguna memilih **Yes**:
  * Jalankan perintah `DELETE FROM tb_order_laundry WHERE id_order = @id` ke MySQL.
  * Munculkan pesan informasi: *"Data order berhasil dihapus !"*.
  * Reset variabel ID terpilih, bersihkan input, lalu perbarui `dgvLaundry` dan label ringkasan otomatis.

### 4. Pencarian Data Sederhana
* Ketikkan kata kunci pada `txtCari` lalu klik tombol **Cari** (`btnCari`) untuk menyaring baris pada `tb_order_laundry` berdasarkan `nama_pelanggan` atau `kode_order` menggunakan operator SQL `LIKE @keyword` (format nilai parameter: `"%" + txtCari.Text.Trim() + "%"`).
* Hasil pencarian ditampilkan pada `dgvLaundry` dan label ringkasan ikut menyesuaikan data hasil filter.
* Klik tombol **Reset** (`btnReset`) untuk mengosongkan `txtCari` dan memuat ulang seluruh data order.

---

## V. PANDUAN CARA COMMIT & PUSH MELALUI TERMINAL

Pengumpulan tugas wajib melalui **GitHub Public** dengan **minimal 3 kali commit & push berkala**. Ikuti langkah berikut langsung melalui **Terminal** (Command Prompt / PowerShell / Terminal di Visual Studio `Ctrl + ~` / Git Bash) dari dalam **folder root proyek** `REMEDIAL2_DESKTOP_XII_NIS_NAMA`:

### 1. Persiapan Identitas & Inisialisasi Repositori (Dilakukan Sekali di Awal)
Sebelum memulai, pastikan akun GitHub siswa sebelumnya sudah dibersihkan melalui menu **Petunjuk Lab** (`Windows Credential Manager`), lalu buat repositori baru bernama `REMEDIAL2_DESKTOP_XII_NIS_NAMA` di GitHub (atur visibilitas ke **Public**).

```bash
# A. Masuk ke folder proyek Anda (sesuaikan path lokasi penyimpanan Anda)
cd "D:\Projek\REMEDIAL2_DESKTOP_XII_NIS_NAMA"

# B. Atur nama dan email Git pribadi Anda
git config --global user.name "Nama Lengkap Anda"
git config --global user.email "email.github.anda@gmail.com"

# C. Inisialisasi Git lokal, atur branch main, dan tautkan ke URL GitHub Anda
git init
git branch -M main
git remote add origin https://github.com/USERNAME_ANDA/REMEDIAL2_DESKTOP_XII_NIS_NAMA.git
```

> **Catatan:** Cek apakah URL remote sudah benar dengan perintah `git remote -v`. Jika salah ketik URL, perbaiki dengan perintah: `git remote set-url origin https://github.com/USERNAME_BARU/NAMA_REPO.git`.

### 2. Perintah Commit & Push Berkala (Diulang Setiap 30 Menit)
Setiap kali menyelesaikan satu bagian fitur, jalankan 4 perintah berurutan berikut di Terminal:

```bash
# 1. Periksa daftar berkas yang berubah (opsional tapi disarankan)
git status

# 2. Masukkan seluruh perubahan berkas ke area staging
git add .

# 3. Simpan riwayat perubahan (commit) dengan pesan yang jelas
git commit -m "feat: deskripsi singkat fitur yang baru diselesaikan"

# 4. Unggah ke GitHub
# Gunakan -u origin main pada push PERTAMA kali:
git push -u origin main

# Untuk push KE-2, KE-3, dan seterusnya cukup jalankan:
git push
```

> **Login GitHub saat Push Pertama:** Ketika menjalankan `git push -u origin main`, jendela **Git Credential Manager** / browser akan muncul. Pilih **Sign in with your browser** dan masuk memakai akun **GitHub pribadi Anda sendiri**.

### 3. Jadwal Pembagian Waktu & Target 3 Commit (90 Menit)

| Rentang Waktu | Target Pengerjaan | Contoh Perintah Commit di Terminal |
| :--- | :--- | :--- |
| **Menit 0 – 30** | Import `database_laundry.sql`, desain `FormLaundry`, pasang `MySql.Data`, inisialisasi repo GitHub. | `git commit -m "chore: setup proyek winforms, desain form laundry, dan database"` |
| **Menit 30 – 60** | Implementasi tampil data `tb_order_laundry` ke `DataGridView`, pewarnaan status, dan 2 label ringkasan. | `git commit -m "feat: tampil data order ke datagridview dan ringkasan otomatis"` |
| **Menit 60 – 90** | Implementasi tambah data + validasi input, hapus data konfirmasi, fitur cari, dan uji coba penuh. | `git commit -m "feat: implementasi simpan, validasi, hapus, dan pencarian order"` |

### 4. Penanganan Kendala Umum Terminal Git
* **Jika muncul pesan `rejected - failed to push some refs`:** Biasanya karena Anda mencentang pembuatan `README.md` saat membuat repo di GitHub. Jalankan perintah berikut untuk menyinkronkan lalu push ulang:
  ```bash
  git pull origin main --allow-unrelated-histories
  git push -u origin main
  ```
* **Jika file `.vs/` atau `bin/`/`obj/` ikut terbawa sangat besar:** Tidak masalah selama ukuran normal, atau Anda boleh menambahkan file `.gitignore` standar Visual Studio sebelum `git add .`.
* **Pastikan kode terbaru sudah naik ke GitHub:** Buka alamat repositori Anda di browser dan segarkan halaman (*refresh*) sebelum mengirimkan URL ke Portal Lab.

---

## VI. RUBRIK PENILAIAN REMEDIAL 2 (TOTAL: 100 POIN)

| Komponen Penilaian | Bobot | Indikator Keberhasilan |
| :--- | :---: | :--- |
| **1. Koneksi DB, Tampil Data, & Ringkasan** | 30 Poin | Proyek ter-compile tanpa error, terhubung ke `db_laundry_remedial2`, seluruh baris `tb_order_laundry` tampil di `DataGridView`, baris `'Proses'` ditandai warna kuning, serta total order dan total pendapatan akurat. |
| **2. Tambah Data & Validasi Input** | 35 Poin | Validasi field kosong (`.Text`), validasi angka `> 0`, dan cek duplikat `kode_order` berjalan; perintah `INSERT` memakai parameter `@` dengan status default `'Proses'` dan tabel otomatis refresh. |
| **3. Hapus Data Terpilih** | 20 Poin | Klik baris (`CellClick`) aman terhadap header (`e.RowIndex >= 0`), muncul warning bila belum ada baris dipilih, konfirmasi `Yes/No` muncul, dan data terhapus dari MySQL + tabel terbarui. |
| **4. Pencarian Sederhana & Disiplin Git** | 15 Poin | Pencarian `LIKE` berdasarkan nama pelanggan/kode order serta tombol Reset berfungsi benar (10 Poin), ditambah minimal 3 commit & push berkala via Terminal dengan pesan jelas di repositori Public (5 Poin). |
