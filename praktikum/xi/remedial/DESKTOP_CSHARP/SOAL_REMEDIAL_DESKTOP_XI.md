# LEMBAR SOAL UJIAN PRAKTIKUM REMEDIAL (PEMROGRAMAN DESKTOP C# WINFORMS)

**Mata Pelajaran:** Pemrograman Desktop (PBGTM)  
**Kelas:** XI RPL / PPLG  
**Kategori / Sesi:** Remedial Praktikum Desktop (C# Windows Forms)  
**Materi Uji:** Koneksi MySQL, Validasi Input WinForms, Tampil Data (`DataGridView`), Tambah Data (`INSERT`), Hapus Data (`DELETE`), Pencarian Sederhana, & Ringkasan Otomatis (1 Tabel)  
**Studi Kasus:** Sistem Antrean Pesanan Take-Away — "Kedai Kopi Nusantara"  
**Alokasi Waktu:** 90 Menit (1,5 Jam)  
**Target KKM:** 75 / 100

---

## I. INSTRUKSI UMUM

1. **Pembuatan Proyek Visual Studio:**  
   Buat solusi proyek baru pada Visual Studio tipe **Windows Forms App (.NET Framework / .NET)** dengan nama proyek:  
   `REMEDIAL_DESKTOP_XI_NIS_NAMA` *(contoh: `REMEDIAL_DESKTOP_XI_0111655433_IKHSAN`)*.
2. **Paket Konektor MySQL:**  
   Pastikan library **`MySql.Data`** sudah terpasang pada proyek melalui **NuGet Package Manager** (atau referensi `MySql.Data.dll`), dan impor namespace `using MySql.Data.MySqlClient;` di baris atas kode form.
3. **Konfigurasi Database:**  
   Import/jalankan skrip **`database_antrean_kopi.sql`** ke MySQL/MariaDB XAMPP (`127.0.0.1:3306`) agar basis data **`db_kopi_remedial_desktop`** dan tabel **`tb_antrean_kopi`** beserta 5 data awalnya tersedia.
4. **Ruang Lingkup Disederhanakan (Fokus Ketuntasan 90 Menit):**  
   Pada ujian remedial ini **TIDAK ADA** fitur Register, Login, proteksi multi-form, maupun fitur Edit/Update. Anda cukup membangun **1 Form Utama** (`FormAntrean`) yang terhubung stabil ke tabel `tb_antrean_kopi`.
5. **Pengumpulan via GitHub:**  
   Unggah proyek ke repositori GitHub pribadi berstatus **Public** menggunakan panduan Terminal pada Bagian V, lakukan **minimal 3 kali commit & push berkala setiap 30 menit**, lalu kumpulkan URL repositori pada Portal Lab.

---

## II. STRUKTUR DATABASE & DATA DUMMY

Unduh atau salin isi berkas `database_antrean_kopi.sql` dan jalankan di **phpMyAdmin** (tab SQL) atau **MySQL Client**:

**Nama Database:** `db_kopi_remedial_desktop`  
**Nama Tabel:** `tb_antrean_kopi`

### Struktur Tabel `tb_antrean_kopi`

| Nama Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| `id_antrean` | `INT` (Auto Increment, Primary Key) | ID unik antrean |
| `kode_antrean` | `VARCHAR(20)` (Not Null, Unique) | Kode antrean pesanan (misal `KPN-001`) |
| `nama_pelanggan` | `VARCHAR(100)` (Not Null) | Nama pelanggan pemesan |
| `nama_menu` | `VARCHAR(100)` (Not Null) | Nama menu utama yang dipesan |
| `jumlah` | `INT` (Not Null) | Jumlah gelas / porsi |
| `total_harga` | `INT` (Not Null) | Total harga pesanan dalam Rupiah |
| `status_ambil` | `ENUM('Menunggu', 'Sudah Diambil')` | Status pengambilan pesanan (default: `'Menunggu'`) |
| `created_at` | `TIMESTAMP` | Waktu pencatatan pesanan |

### Data Awal untuk Pengujian (5 Baris)

| Kode Antrean | Nama Pelanggan | Nama Menu | Jumlah | Total Harga | Status Ambil | Penanda Visual Baris |
| :--- | :--- | :--- | :---: | :---: | :--- | :--- |
| `KPN-001` | Nadia Kartika | Caramel Macchiato Ice | 2 | Rp 64.000 | Menunggu | **Warna Latar Kuning Lembut** |
| `KPN-002` | Dimas Saputra | Espresso Single Origin Gayo | 1 | Rp 25.000 | Sudah Diambil | Normal (Putih) |
| `KPN-003` | Salsa Amelia | Matcha Latte Signature | 2 | Rp 56.000 | Menunggu | **Warna Latar Kuning Lembut** |
| `KPN-004` | Raka Pratama | Croissant Butter Almond | 3 | Rp 72.000 | Sudah Diambil | Normal (Putih) |
| `KPN-005` | Bagas Wijaya | Earl Grey Milk Tea | 1 | Rp 26.000 | Menunggu | **Warna Latar Kuning Lembut** |

* **Ringkasan Awal yang Diharapkan:** Total Antrean = **5 Antrean**, Total Nilai Transaksi = **Rp 243.000**.

### Panduan Pengingat Sintaks C# & MySQL (Anti-Typo)

Perhatikan 4 pola dasar berikut agar tidak terjadi error saat kompilasi maupun eksekusi query:

```csharp
// 1. Format Connection String MySQL XAMPP yang benar (pakai titik koma ';', bukan koma ','):
string connStr = "server=localhost;port=3306;user=root;password=;database=db_kopi_remedial_desktop;";

// 2. Selalu gunakan properti .Text saat membaca/memvalidasi TextBox (BUKAN nama objek TextBox-nya):
if (string.IsNullOrWhiteSpace(txtKodeAntrean.Text)) { /* munculkan peringatan */ }

// 3. Gunakan Parameter '@' untuk mencegah error sintaks tanda kutip & SQL Injection:
string sql = "INSERT INTO tb_antrean_kopi (kode_antrean, nama_pelanggan) VALUES (@kode, @pelanggan)";
MySqlCommand cmd = new MySqlCommand(sql, conn);
cmd.Parameters.AddWithValue("@kode", txtKodeAntrean.Text.Trim());
cmd.Parameters.AddWithValue("@pelanggan", txtNamaPelanggan.Text.Trim());

// 4. Perbedaan ExecuteReader() vs ExecuteNonQuery():
// - SELECT -> pakai cmd.ExecuteReader() atau MySqlDataAdapter
// - INSERT / DELETE -> pakai cmd.ExecuteNonQuery()
```

---

## III. ACUAN KOMPONEN ANTARMUKA (`FormAntrean`)

Susun seluruh komponen berikut secara rapi dan proporsional pada **1 Form (`FormAntrean`)**:

| Nama Kontrol (Saran) | Jenis Kontrol | Fungsi pada Form |
| :--- | :--- | :--- |
| `txtKodeAntrean` | `TextBox` | Input kode antrean (contoh: `KPN-006`) |
| `txtNamaPelanggan` | `TextBox` | Input nama pelanggan |
| `txtNamaMenu` | `TextBox` | Input nama menu pesanan |
| `txtJumlah` | `TextBox` | Input jumlah porsi/gelas (angka bulat) |
| `txtTotalHarga` | `TextBox` | Input total harga pesanan dalam Rupiah (angka bulat) |
| `btnSimpan` | `Button` | Menyimpan data antrean baru ke MySQL |
| `btnHapus` | `Button` | Menghapus baris antrean yang dipilih di tabel |
| `btnBersihkan` | `Button` | Mengosongkan seluruh field input dan reset pilihan |
| `txtCari` | `TextBox` | Kata kunci pencarian berdasarkan nama pelanggan / kode antrean |
| `btnCari` & `btnReset` | `Button` | Menjalankan pencarian data & menampilkan ulang semua data |
| `dgvAntrean` | `DataGridView` | Menampilkan daftar seluruh antrean dari `tb_antrean_kopi` |
| `lblTotalAntrean` | `Label` | Menampilkan jumlah total antrean yang tampil di tabel |
| `lblTotalNilai` | `Label` | Menampilkan akumulasi nominal `total_harga` seluruh antrean |

---

## IV. PETUNJUK SOAL & SPESIFIKASI FITUR

### 1. Tampil Data (`DataGridView`), Penanda Status, & Ringkasan Otomatis
* Saat `FormAntrean` pertama kali dibuka (`Form_Load`), aplikasi otomatis mengambil seluruh data dari `tb_antrean_kopi` (diurutkan dari `id_antrean DESC` atau terbaru di atas) dan menampilkannya ke `dgvAntrean`.
* Kolom yang wajib tampil pada `dgvAntrean`: `id_antrean` (boleh disembunyikan dengan `Visible = false` atau ditampilkan), `kode_antrean`, `nama_pelanggan`, `nama_menu`, `jumlah`, `total_harga`, dan `status_ambil`.
* **Penanda Visual Status:**
  * Jika nilai kolom `status_ambil` adalah `"Menunggu"`, ubah warna latar belakang baris pada `dgvAntrean` menjadi kuning lembut (`Color.LightYellow`).
  * Jika `"Sudah Diambil"`, gunakan warna latar standar (`Color.White`).
* **Label Ringkasan Otomatis:**
  * `lblTotalAntrean` menampilkan total baris data antrean (contoh: `Total Antrean: 5 Data`).
  * `lblTotalNilai` menampilkan total penjumlahan kolom `total_harga` (contoh: `Total Nilai: Rp 243.000`).

### 2. Tambah Data Antrean Baru & Validasi Input
* Ketika tombol **Simpan** (`btnSimpan`) diklik:
  * Periksa seluruh field input (`txtKodeAntrean`, `txtNamaPelanggan`, `txtNamaMenu`, `txtJumlah`, `txtTotalHarga`). Apabila ada yang kosong, tampilkan warning: *"Semua field wajib diisi !"*.
  * Pastikan `txtJumlah` dan `txtTotalHarga` berisi angka valid menggunakan `int.TryParse(...)` serta bernilai **lebih dari 0**. Apabila tidak valid, tampilkan warning: *"Jumlah dan total harga harus berupa angka lebih dari 0 !"*.
  * Periksa keunikan `kode_antrean` di `tb_antrean_kopi` (atau tangani `MySqlException` nomor duplikat `1062`). Jika kode antrean sudah terdaftar, tampilkan warning: *"Kode antrean sudah terdaftar !"*.
  * Jika seluruh validasi lolos, simpan data ke `tb_antrean_kopi` dengan nilai `status_ambil` otomatis diisi **`'Menunggu'`**.
  * Munculkan pesan informasi: *"Data antrean berhasil ditambahkan !"*, bersihkan seluruh kotak input, serta perbarui `dgvAntrean` dan label ringkasan secara otomatis.

### 3. Hapus Data Antrean Terpilih
* Ketika salah satu baris pada `dgvAntrean` diklik (`CellClick`, pastikan memakai `if (e.RowIndex >= 0)`), simpan `id_antrean` dari baris yang dipilih ke variabel penampung pada form.
* Apabila tombol **Hapus** (`btnHapus`) diklik saat belum ada baris data yang dipilih, tampilkan warning: *"Pilih data antrean yang ingin dihapus terlebih dahulu !"*.
* Jika sudah ada baris yang dipilih, tampilkan kotak dialog konfirmasi `MessageBoxButtons.YesNo` dengan pesan: *"Apakah Anda yakin ingin menghapus antrean ini ?"*.
* Jika pengguna memilih **Yes**:
  * Jalankan perintah `DELETE FROM tb_antrean_kopi WHERE id_antrean = @id` ke MySQL.
  * Munculkan pesan informasi: *"Data antrean berhasil dihapus !"*.
  * Reset variabel ID terpilih, bersihkan input, lalu perbarui `dgvAntrean` dan label ringkasan otomatis.

### 4. Pencarian Data Sederhana
* Ketikkan kata kunci pada `txtCari` lalu klik tombol **Cari** (`btnCari`) untuk menyaring baris pada `tb_antrean_kopi` berdasarkan `nama_pelanggan` atau `kode_antrean` menggunakan operator SQL `LIKE @keyword` (format nilai parameter: `"%" + txtCari.Text.Trim() + "%"`).
* Hasil pencarian ditampilkan pada `dgvAntrean` dan label ringkasan ikut menyesuaikan data hasil filter.
* Klik tombol **Reset** (`btnReset`) untuk mengosongkan `txtCari` dan memuat ulang seluruh data antrean.

---

## V. PANDUAN CARA COMMIT & PUSH MELALUI TERMINAL

Pengumpulan tugas wajib melalui **GitHub Public** dengan **minimal 3 kali commit & push berkala**. Jalankan perintah berikut melalui **Terminal** (Command Prompt / PowerShell / Terminal Visual Studio `Ctrl + ~`) dari dalam folder root proyek `REMEDIAL_DESKTOP_XI_NIS_NAMA`:

### 1. Inisialisasi Repositori (Sekali di Awal)
```bash
cd "D:\Projek\REMEDIAL_DESKTOP_XI_NIS_NAMA"
git config --global user.name "Nama Lengkap Anda"
git config --global user.email "email.github.anda@gmail.com"
git init
git branch -M main
git remote add origin https://github.com/USERNAME_ANDA/REMEDIAL_DESKTOP_XI_NIS_NAMA.git
```

### 2. Perintah Commit & Push Berkala (Setiap 30 Menit)
```bash
git status
git add .
git commit -m "feat: deskripsi singkat fitur yang baru diselesaikan"
git push -u origin main   # push pertama kali (selanjutnya cukup: git push)
```

### 3. Jadwal Pembagian Waktu & Target 3 Commit (90 Menit)

| Rentang Waktu | Target Pengerjaan | Contoh Perintah Commit di Terminal |
| :--- | :--- | :--- |
| **Menit 0 – 30** | Import `database_antrean_kopi.sql`, desain `FormAntrean`, pasang `MySql.Data`, inisialisasi repo GitHub. | `git commit -m "chore: setup proyek winforms, desain form antrean, dan database"` |
| **Menit 30 – 60** | Implementasi tampil data `tb_antrean_kopi` ke `DataGridView`, pewarnaan status, dan 2 label ringkasan. | `git commit -m "feat: tampil data antrean ke datagridview dan ringkasan otomatis"` |
| **Menit 60 – 90** | Implementasi tambah data + validasi input, hapus data konfirmasi, fitur cari, dan uji coba penuh. | `git commit -m "feat: implementasi simpan, validasi, hapus, dan pencarian antrean"` |

---

## VI. RUBRIK PENILAIAN REMEDIAL (TOTAL: 100 POIN)

| Komponen Penilaian | Bobot | Indikator Keberhasilan |
| :--- | :---: | :--- |
| **1. Koneksi DB, Tampil Data, & Ringkasan** | 30 Poin | Proyek ter-compile tanpa error, terhubung ke `db_kopi_remedial_desktop`, seluruh baris `tb_antrean_kopi` tampil di `DataGridView`, baris `'Menunggu'` ditandai kuning, serta total antrean & total nilai akurat. |
| **2. Tambah Data & Validasi Input** | 35 Poin | Validasi field kosong (`.Text`), validasi angka `> 0`, dan cek duplikat `kode_antrean` berjalan; perintah `INSERT` memakai parameter `@` dengan status default `'Menunggu'` dan tabel otomatis refresh. |
| **3. Hapus Data Terpilih** | 20 Poin | Klik baris (`CellClick`) aman terhadap header (`e.RowIndex >= 0`), muncul warning bila belum ada baris dipilih, konfirmasi `Yes/No` muncul, dan data terhapus dari MySQL + tabel terbarui. |
| **4. Pencarian Sederhana & Disiplin Git** | 15 Poin | Pencarian `LIKE` berdasarkan nama pelanggan/kode antrean serta tombol Reset berfungsi benar (10 Poin), ditambah minimal 3 commit & push berkala via Terminal di repositori Public (5 Poin). |
