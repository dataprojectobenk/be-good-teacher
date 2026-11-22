# SOAL PENILAIAN AKHIR SEMESTER (PAS) - ESSAY
**Mata Pelajaran:** Pemrograman Desktop (C# WinForms) | **Kelas:** XII RPL / PPLG  
**Alokasi Waktu:** 60 Menit | **Sifat:** Terbuka Logika / Tutup Buku

---

## I. PETUNJUK PENGERJAAN
1. Tuliskan Nama Lengkap, NIS, dan Kelas pada lembar jawaban Anda.
2. Gunakan **Tabel 1** dan **Tabel 2** di bawah sebagai acuan nama objek kontrol form.
3. Tuliskan kode program C# Windows Forms secara rapi, jelas, dan terstruktur.

---

## II. TABEL ACUAN KOMPONEN FORM & DATABASE

**Tabel 1: Komponen Antarmuka Form Masuk (`FormLogin`)**
| Nama Objek | Tipe Kontrol | Properti / Event | Fungsi Komponen |
| :--- | :--- | :--- | :--- |
| `txtUsername` | TextBox | `Text`, `Focus()` | Kotak input nama pengguna apoteker |
| `txtPassword` | TextBox | `Text`, `PasswordChar` | Kotak input kata sandi apoteker |
| `btnLogin` | Button | `Click` event | Tombol pemroses autentikasi login |
| `FormDashboard` | Form | `Show()`, `Hide()` | Form jendela menu utama operasional apotek |

**Tabel 2: Komponen Form & Database Gudang Farmasi (`FormGudang`)**
| Nama Objek | Tipe Kontrol | Kolom Terkait | Fungsi Komponen |
| :--- | :--- | :--- | :--- |
| `dgvSuplemen` | DataGridView | `Rows.Add()`, `CellClick` | Menampilkan data tabel `tb_suplemen` |
| `txtNamaBarang` | TextBox | Kolom `nama_barang` | Menampilkan nilai kolom `nama_barang` |
| `txtHargaSatuan` | TextBox | Kolom `harga_satuan` | Menampilkan nilai kolom `harga_satuan` |
| `lblStatusStok` | Label | `Text`, `ForeColor` | Menampilkan teks & warna status persediaan |
| *Kolom DB:* | *tb_suplemen* | `id_suplemen`, `nama_barang`, `stok`, `harga_satuan`, `batas_minimum` | |

---

## III. BUTIR SOAL ESSAY

### A. Jawablah seluruh pertanyaan uraian berikut secara tepat dan ringkas:

1. Berdasarkan **Tabel 1 (`FormLogin`)**, ketika login apoteker berhasil, form login harus disembunyikan dan `FormDashboard` dimunculkan ke layar.
   a. Jelaskan fungsi dari perintah `this.Hide()`.
   b. Tuliskan kode C# untuk membuat dan menampilkan objek `FormDashboard`.
   c. Tuliskan sintaksis `MessageBox.Show()` untuk notifikasi *"Login Berhasil, Selamat Bertugas !"*.

2. Berdasarkan **Tabel 1 (`FormLogin`)**, sistem wajib memeriksa isian sebelum diproses. Tuliskan potongan kode percabangan C# (`if-else`) untuk:
   a. Memeriksa apakah `txtUsername.Text` atau `txtPassword.Text` masih kosong menggunakan method `string.IsNullOrWhiteSpace()`.
   b. Memunculkan kotak peringatan *"Semua field wajib diisi !"*.
   c. Mengembalikan fokus kursor ke `txtUsername` menggunakan method `Focus()`.

3. Berdasarkan **Tabel 2 (`FormGudang`)**, pengambilan data dari basis data MySQL dilakukan menggunakan objek perintah `MySqlCommand` dan pembaca data `MySqlDataReader`.
   a. Jelaskan perbedaan fungsi antara method `ExecuteReader()` dan `ExecuteNonQuery()` pada objek `MySqlCommand`.
   b. Tuliskan contoh perulangan `while (reader.Read())` untuk membaca data hasil kueri dan memasukkan nilai kolom `"nama_barang"` serta `"harga_satuan"` ke dalam baris komponen `dgvSuplemen` menggunakan method `Rows.Add()`!

4. Berdasarkan komponen pada **Tabel 2 (`FormGudang`)**, ketika baris tabel diklik: Tuliskan potongan kode pada event `dgvSuplemen_CellClick` (dengan pengecekan `if (e.RowIndex >= 0)`) untuk memindahkan data baris terpilih ke form:
   a. Kolom `"nama_barang"` ke `txtNamaBarang.Text`.
   b. Kolom `"harga_satuan"` ke `txtHargaSatuan.Text`.

5. Berdasarkan kolom `stok` dan `batas_minimum` pada **Tabel 2 (`FormGudang`)**, tuliskan kode percabangan C# (`if-else`) untuk mengevaluasi variabel `int stok` dan `int batasMinimum`:
   a. Jika `stok <= batasMinimum`, ubah `lblStatusStok.Text` menjadi **"Kritis / Perlu Restock"** dan warna teks `ForeColor` menjadi `Color.Red`.
   b. Jika tidak, ubah teks menjadi **"Stok Aman"** dan warna teks menjadi `Color.Green`.

---

## IV. PEDOMAN PENSKORAN & KUNCI JAWABAN (GURU)

| No | Kriteria Kunci Jawaban | Skor |
| :---: | :--- | :---: |
| **1** | a. `this.Hide()` menyembunyikan form login tanpa membuang objeknya dari RAM.<br>b. `FormDashboard d = new FormDashboard(); d.Show(); this.Hide();`<br>c. `MessageBox.Show("Login Berhasil, Selamat Bertugas !", "Informasi", MessageBoxButtons.OK, MessageBoxIcon.Information);` | 20 |
| **2** | `if (string.IsNullOrWhiteSpace(txtUsername.Text) \|\| string.IsNullOrWhiteSpace(txtPassword.Text)) { MessageBox.Show("Semua field wajib diisi !", "Peringatan", MessageBoxButtons.OK, MessageBoxIcon.Warning); txtUsername.Focus(); return; }` | 20 |
| **3** | a. `ExecuteReader()` mengeksekusi kueri `SELECT` dan menghasilkan objek `MySqlDataReader` untuk membaca data baris per baris.<br>`ExecuteNonQuery()` mengeksekusi kueri manipulasi data (`INSERT`/`UPDATE`/`DELETE`) tanpa mengembalikan result set baris data.<br>b. `while (reader.Read()) { dgvSuplemen.Rows.Add(reader["nama_barang"].ToString(), reader["harga_satuan"].ToString()); }` | 20 |
| **4** | `if (e.RowIndex >= 0) { DataGridViewRow r = dgvSuplemen.Rows[e.RowIndex]; txtNamaBarang.Text = r.Cells["nama_barang"].Value.ToString(); txtHargaSatuan.Text = r.Cells["harga_satuan"].Value.ToString(); }` | 20 |
| **5** | `if (stok <= batasMinimum) { lblStatusStok.Text = "Kritis / Perlu Restock"; lblStatusStok.ForeColor = Color.Red; } else { lblStatusStok.Text = "Stok Aman"; lblStatusStok.ForeColor = Color.Green; }` | 20 |
| **TOT** | **Skor Maksimum Kumulatif** | **100** |
