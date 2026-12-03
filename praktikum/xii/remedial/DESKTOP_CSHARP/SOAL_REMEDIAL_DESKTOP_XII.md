# LEMBAR SOAL UJIAN PRAKTIKUM REMEDIAL (PEMROGRAMAN DESKTOP C# WINFORMS)

**Mata Pelajaran:** Pemrograman Desktop (PBGTM)  
**Kelas:** XII RPL / PPLG  
**Kategori / Sesi:** Remedial Praktikum Desktop (C# Windows Forms)  
**Materi Uji:** Koneksi MySQL, Validasi Input WinForms, Tampil Data (`DataGridView`), Tambah Data (`INSERT`), Hapus Data (`DELETE`), Pencarian Sederhana, & Ringkasan Otomatis (1 Tabel)  
**Studi Kasus:** Sistem Antrean Resep & Penyerahan Obat — "Apotek FarmaMedika"  
**Alokasi Waktu:** 90 Menit (1,5 Jam)  
**Target KKM:** 75 / 100

---

## I. INSTRUKSI UMUM

1. **Pembuatan Proyek Visual Studio:**  
   Buat solusi proyek baru pada Visual Studio tipe **Windows Forms App (.NET Framework / .NET)** dengan nama proyek:  
   `REMEDIAL_DESKTOP_XII_NIS_NAMA` *(contoh: `REMEDIAL_DESKTOP_XII_242507005_AZRIL`)*.
2. **Paket Konektor MySQL:**  
   Pastikan library **`MySql.Data`** sudah terpasang pada proyek melalui **NuGet Package Manager** (atau referensi `MySql.Data.dll`), dan impor namespace `using MySql.Data.MySqlClient;` di baris atas kode form.
3. **Konfigurasi Database:**  
   Import/jalankan skrip **`database_resep.sql`** ke MySQL/MariaDB XAMPP (`127.0.0.1:3306`) agar basis data **`db_apotek_remedial_desktop`** dan tabel **`tb_resep`** beserta 5 data awalnya tersedia.
4. **Ruang Lingkup Disederhanakan (Fokus Ketuntasan 90 Menit):**  
   Pada ujian remedial ini **TIDAK ADA** fitur Register, Login, proteksi multi-form, maupun fitur Edit/Update. Anda cukup membangun **1 Form Utama** (`FormResep`) yang terhubung stabil ke tabel `tb_resep`.
5. **Pengumpulan via GitHub:**  
   Unggah proyek ke repositori GitHub pribadi berstatus **Public** menggunakan panduan Terminal pada Bagian V, lakukan **minimal 3 kali commit & push berkala setiap 30 menit**, lalu kumpulkan URL repositori pada Portal Lab.

---

## II. STRUKTUR DATABASE & DATA DUMMY

Unduh atau salin isi berkas `database_resep.sql` dan jalankan di **phpMyAdmin** (tab SQL) atau **MySQL Client**:

**Nama Database:** `db_apotek_remedial_desktop`  
**Nama Tabel:** `tb_resep`

### Struktur Tabel `tb_resep`

| Nama Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id_resep` | `INT` (Auto Increment, Primary Key) | ID unik resep |
| `kode_resep` | `VARCHAR(20)` (Not Null, Unique) | Kode antrean resep (misal `RSP-001`) |
| `nama_pasien` | `VARCHAR(100)` (Not Null) | Nama lengkap pasien |
| `nama_obat` | `VARCHAR(100)` (Not Null) | Nama obat utama pada resep |
| `jumlah` | `INT` (Not Null) | Jumlah kemasan / item obat |
| `total_harga` | `INT` (Not Null) | Total biaya resep dalam Rupiah |
| `status_ambil` | `ENUM('Menunggu', 'Sudah Diambil')` | Status penyerahan obat (default: `'Menunggu'`) |
| `created_at` | `TIMESTAMP` | Waktu pencatatan resep |

### Data Awal untuk Pengujian (5 Baris)

| Kode Resep | Nama Pasien | Nama Obat | Jumlah | Total Harga | Status Ambil | Penanda Visual Baris |
| :--- | :--- | :--- | :---: | :---: | :--- | :--- |
| `RSP-001` | Rina Safitri | Paracetamol 500mg Strip | 2 | Rp 16.000 | Menunggu | **Warna Latar Kuning Lembut** |
| `RSP-002` | Dani Pratama | Amoxicillin 500mg Strip | 1 | Rp 18.000 | Sudah Diambil | Normal (Putih) |
| `RSP-003` | Siti Rahma | Vitamin C 500mg Botol | 1 | Rp 25.000 | Menunggu | **Warna Latar Kuning Lembut** |
| `RSP-004` | Budi Santoso | Antasida Doen Tablet | 3 | Rp 21.000 | Sudah Diambil | Normal (Putih) |
| `RSP-005` | Nadia Putri | OBH Combi Sirup 100ml | 2 | Rp 34.000 | Menunggu | **Warna Latar Kuning Lembut** |

* **Ringkasan Awal yang Diharapkan:** Total Resep = **5 Resep**, Total Nilai Transaksi = **Rp 114.000**.

### Panduan Pengingat Sintaks C# & MySQL (Anti-Typo)

Agar kesalahan teknis pada praktikum sebelumnya tidak terulang, perhatikan 4 pola dasar berikut:

```csharp
// 1. Format Connection String MySQL XAMPP yang benar (pakai titik koma ';', bukan koma ','):
string connStr = "server=localhost;port=3306;user=root;password=;database=db_apotek_remedial_desktop;";

// 2. Selalu gunakan properti .Text saat membaca/memvalidasi TextBox (BUKAN nama objek TextBox-nya):
if (string.IsNullOrWhiteSpace(txtKodeResep.Text)) { /* munculkan peringatan */ }

// 3. Gunakan Parameter '@' untuk mencegah error sintaks tanda kutip & SQL Injection:
string sql = "INSERT INTO tb_resep (kode_resep, nama_pasien) VALUES (@kode, @pasien)";
MySqlCommand cmd = new MySqlCommand(sql, conn); // argumen ke-2 adalah objek MySqlConnection, bukan connStr
cmd.Parameters.AddWithValue("@kode", txtKodeResep.Text.Trim());
cmd.Parameters.AddWithValue("@pasien", txtNamaPasien.Text.Trim());

// 4. Perbedaan ExecuteReader() vs ExecuteNonQuery():
// - SELECT -> pakai cmd.ExecuteReader() lalu baca dengan while (reader.Read())
// - INSERT / DELETE -> pakai cmd.ExecuteNonQuery()
```

---

## III. ACUAN KOMPONEN ANTARMUKA (`FormResep`)

Susun seluruh komponen berikut secara rapi dan proporsional pada **1 Form (`FormResep`)**:

| Nama Kontrol (Saran) | Jenis Kontrol | Fungsi pada Form |
| :--- | :--- | :--- |
| `txtKodeResep` | `TextBox` | Input kode resep (contoh: `RSP-006`) |
| `txtNamaPasien` | `TextBox` | Input nama lengkap pasien |
| `txtNamaObat` | `TextBox` | Input nama obat |
| `txtJumlah` | `TextBox` | Input jumlah item obat (angka bulat) |
| `txtTotalHarga` | `TextBox` | Input total harga resep dalam Rupiah (angka bulat) |
| `btnSimpan` | `Button` | Menyimpan data resep baru ke MySQL |
| `btnHapus` | `Button` | Menghapus baris resep yang dipilih di tabel |
| `btnBersihkan` | `Button` | Mengosongkan seluruh field input dan reset pilihan |
| `txtCari` | `TextBox` | Kata kunci pencarian berdasarkan nama pasien / kode resep |
| `btnCari` & `btnReset` | `Button` | Menjalankan pencarian data & menampilkan ulang semua data |
| `dgvResep` | `DataGridView` | Menampilkan daftar seluruh resep dari `tb_resep` |
| `lblTotalResep` | `Label` | Menampilkan jumlah total resep yang tampil di tabel |
| `lblTotalNilai` | `Label` | Menampilkan akumulasi nominal `total_harga` seluruh resep |

---

## IV. PETUNJUK SOAL & SPESIFIKASI FITUR

### 1. Tampil Data (`DataGridView`), Penanda Status, & Ringkasan Otomatis
* Saat `FormResep` pertama kali dibuka (`Form_Load`), aplikasi otomatis mengambil seluruh data dari `tb_resep` (diurutkan dari `id_resep DESC` atau terbaru di atas) dan menampilkannya ke `dgvResep`.
* Kolom yang wajib tampil pada `dgvResep`: `id_resep` (boleh disembunyikan dengan `Visible = false` atau ditampilkan), `kode_resep`, `nama_pasien`, `nama_obat`, `jumlah`, `total_harga`, dan `status_ambil`.
* **Penanda Visual Status:**
  * Jika nilai kolom `status_ambil` adalah `"Menunggu"`, ubah warna latar belakang baris pada `dgvResep` menjadi kuning lembut (`Color.LightYellow`).
  * Jika `"Sudah Diambil"`, gunakan warna latar standar (`Color.White`).
* **Label Ringkasan Otomatis:**
  * `lblTotalResep` menampilkan total baris data resep (contoh: `Total Resep: 5 Data`).
  * `lblTotalNilai` menampilkan total penjumlahan kolom `total_harga` (contoh: `Total Nilai: Rp 114.000`).

### 2. Tambah Data Resep Baru & Validasi Input
* Ketika tombol **Simpan** (`btnSimpan`) diklik:
  * Periksa seluruh field input (`txtKodeResep`, `txtNamaPasien`, `txtNamaObat`, `txtJumlah`, `txtTotalHarga`). Apabila ada yang kosong, tampilkan warning: *"Semua field wajib diisi !"*.
  * Pastikan `txtJumlah` dan `txtTotalHarga` berisi angka valid menggunakan `int.TryParse(...)` serta bernilai **lebih dari 0**. Apabila tidak valid, tampilkan warning: *"Jumlah dan total harga harus berupa angka lebih dari 0 !"*.
  * Periksa keunikan `kode_resep` di `tb_resep` (atau tangani `MySqlException` nomor duplikat `1062`). Jika kode resep sudah terdaftar, tampilkan warning: *"Kode resep sudah terdaftar !"*.
  * Jika seluruh validasi lolos, simpan data ke `tb_resep` dengan nilai `status_ambil` otomatis diisi **`'Menunggu'`**.
  * Munculkan pesan informasi: *"Data resep berhasil ditambahkan !"*, bersihkan seluruh kotak input, serta perbarui `dgvResep` dan label ringkasan secara otomatis.

### 3. Hapus Data Resep Terpilih
* Ketika salah satu baris pada `dgvResep` diklik (`CellClick`, pastikan memakai `if (e.RowIndex >= 0)`), simpan `id_resep` dan `kode_resep` dari baris yang dipilih ke variabel penampung pada form.
* Apabila tombol **Hapus** (`btnHapus`) diklik saat belum ada baris data yang dipilih, tampilkan warning: *"Pilih data resep yang ingin dihapus terlebih dahulu !"*.
* Jika sudah ada baris yang dipilih, tampilkan kotak dialog konfirmasi `MessageBoxButtons.YesNo` dengan pesan: *"Apakah Anda yakin ingin menghapus resep ini ?"*.
* Jika pengguna memilih **Yes**:
  * Jalankan perintah `DELETE FROM tb_resep WHERE id_resep = @id` ke MySQL.
  * Munculkan pesan informasi: *"Data resep berhasil dihapus !"*.
  * Reset variabel ID terpilih, bersihkan input, lalu perbarui `dgvResep` dan label ringkasan otomatis.

### 4. Pencarian Data Sederhana
* Ketikkan kata kunci pada `txtCari` lalu klik tombol **Cari** (`btnCari`) untuk menyaring baris pada `tb_resep` berdasarkan `nama_pasien` atau `kode_resep` menggunakan operator SQL `LIKE @keyword` (format nilai parameter: `"%" + txtCari.Text.Trim() + "%"`).
* Hasil pencarian ditampilkan pada `dgvResep` dan label ringkasan ikut menyesuaikan data hasil filter.
* Klik tombol **Reset** (`btnReset`) untuk mengosongkan `txtCari` dan memuat ulang seluruh data resep.

---

## V. PANDUAN CARA COMMIT & PUSH MELALUI TERMINAL

Pengumpulan tugas wajib melalui **GitHub Public** dengan **minimal 3 kali commit & push berkala**. Ikuti langkah berikut langsung melalui **Terminal** (Command Prompt / PowerShell / Terminal di Visual Studio `Ctrl + ~` / Git Bash) dari dalam **folder root proyek** `REMEDIAL_DESKTOP_XII_NIS_NAMA`:

### 1. Persiapan Identitas & Inisialisasi Repositori (Dilakukan Sekali di Awal)
Sebelum memulai, pastikan akun GitHub siswa sebelumnya sudah dibersihkan melalui menu **Petunjuk Lab** (`Windows Credential Manager`), lalu buat repositori baru bernama `REMEDIAL_DESKTOP_XII_NIS_NAMA` di GitHub (atur visibilitas ke **Public**).

```bash
# A. Masuk ke folder proyek Anda (sesuaikan path lokasi penyimpanan Anda)
cd "D:\Projek\REMEDIAL_DESKTOP_XII_NIS_NAMA"

# B. Atur nama dan email Git pribadi Anda
git config --global user.name "Nama Lengkap Anda"
git config --global user.email "email.github.anda@gmail.com"

# C. Inisialisasi Git lokal, atur branch main, dan tautkan ke URL GitHub Anda
git init
git branch -M main
git remote add origin https://github.com/USERNAME_ANDA/REMEDIAL_DESKTOP_XII_NIS_NAMA.git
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
| **Menit 0 – 30** | Import `database_resep.sql`, desain `FormResep`, pasang `MySql.Data`, inisialisasi repo GitHub. | `git commit -m "chore: setup proyek winforms, desain form resep, dan database"` |
| **Menit 30 – 60** | Implementasi tampil data `tb_resep` ke `DataGridView`, pewarnaan status, dan 2 label ringkasan. | `git commit -m "feat: tampil data resep ke datagridview dan ringkasan otomatis"` |
| **Menit 60 – 90** | Implementasi tambah data + validasi input, hapus data konfirmasi, fitur cari, dan uji coba penuh. | `git commit -m "feat: implementasi simpan, validasi, hapus, dan pencarian resep"` |

### 4. Penanganan Kendala Umum Terminal Git
* **Jika muncul pesan `rejected - failed to push some refs`:** Biasanya karena Anda mencentang pembuatan `README.md` saat membuat repo di GitHub. Jalankan perintah berikut untuk menyinkronkan lalu push ulang:
  ```bash
  git pull origin main --allow-unrelated-histories
  git push -u origin main
  ```
* **Jika file `.vs/` atau `bin/`/`obj/` ikut terbawa sangat besar:** Tidak masalah selama ukuran normal, atau Anda boleh menambahkan file `.gitignore` standar Visual Studio sebelum `git add .`.
* **Pastikan kode terbaru sudah naik ke GitHub:** Buka alamat repositori Anda di browser dan segarkan halaman (*refresh*) sebelum mengirimkan URL ke Portal Lab.

---

## VI. RUBRIK PENILAIAN REMEDIAL (TOTAL: 100 POIN)

| Komponen Penilaian | Bobot | Indikator Keberhasilan |
| :--- | :---: | :--- |
| **1. Koneksi DB, Tampil Data, & Ringkasan** | 30 Poin | Proyek ter-compile tanpa error, terhubung ke `db_apotek_remedial_desktop`, seluruh baris `tb_resep` tampil di `DataGridView`, baris `'Menunggu'` ditandai warna kuning, serta total resep dan total nilai akurat. |
| **2. Tambah Data & Validasi Input** | 35 Poin | Validasi field kosong (`.Text`), validasi angka `> 0`, dan cek duplikat `kode_resep` berjalan; perintah `INSERT` memakai parameter `@` dengan status default `'Menunggu'` dan tabel otomatis refresh. |
| **3. Hapus Data Terpilih** | 20 Poin | Klik baris (`CellClick`) aman terhadap header (`e.RowIndex >= 0`), muncul warning bila belum ada baris dipilih, konfirmasi `Yes/No` muncul, dan data terhapus dari MySQL + tabel terbarui. |
| **4. Pencarian Sederhana & Disiplin Git** | 15 Poin | Pencarian `LIKE` berdasarkan nama pasien/kode resep serta tombol Reset berfungsi benar (10 Poin), ditambah minimal 3 commit & push berkala via Terminal dengan pesan jelas di repositori Public (5 Poin). |
