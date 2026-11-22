# SOAL PENILAIAN AKHIR SEMESTER (PAS) - ESSAY
**Mata Pelajaran:** Pemrograman Desktop (C# WinForms) | **Kelas:** XI RPL / PPLG  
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
| `txtUsername` | TextBox | `Text`, `Focus()` | Kotak input nama pengguna |
| `txtPassword` | TextBox | `Text`, `PasswordChar` | Kotak input kata sandi |
| `btnLogin` | Button | `Click` event | Tombol eksekusi login |
| `FormDashboard` | Form | `Show()`, `Hide()` | Form jendela menu utama kasir |

**Tabel 2: Komponen Form & Database Gudang (`FormGudang`)**
| Nama Objek | Tipe Kontrol | Kolom Terkait | Fungsi Komponen |
| :--- | :--- | :--- | :--- |
| `dgvBahan` | DataGridView | `Rows.Add()`, `CellClick` | Menampilkan data tabel `tb_bahan_baku` |
| `txtNamaBahan` | TextBox | Kolom `nama_bahan` | Menampilkan nama bahan baku |
| `txtHarga` | TextBox | Kolom `harga_satuan` | Menampilkan harga per satuan |
| `lblStatus` | Label | `Text`, `ForeColor` | Label status & warna peringatan stok |
| *Kolom DB:* | *tb_bahan_baku* | `id_bahan`, `nama_bahan`, `stok`, `harga_satuan`, `batas_minimum` | |

---

## III. BUTIR SOAL ESSAY

### A. Jawablah seluruh pertanyaan uraian berikut secara tepat dan ringkas:

1. Berdasarkan **Tabel 1 (`FormLogin`)**, ketika login kasir berhasil, form login harus disembunyikan dan `FormDashboard` dimunculkan ke layar.
   a. Jelaskan fungsi dari perintah `this.Hide()`.
   b. Tuliskan kode C# untuk membuat dan menampilkan objek `FormDashboard`.
   c. Tuliskan sintaksis `MessageBox.Show()` untuk notifikasi *"Login Berhasil !"*.

2. Berdasarkan **Tabel 1 (`FormLogin`)**, sistem wajib memeriksa isian sebelum diproses. Tuliskan potongan kode percabangan C# (`if-else`) untuk:
   a. Memeriksa apakah `txtUsername.Text` atau `txtPassword.Text` masih kosong menggunakan method `string.IsNullOrWhiteSpace()`.
   b. Memunculkan kotak peringatan *"Semua field wajib diisi !"*.
   c. Mengembalikan kursor ke `txtUsername` menggunakan method `Focus()`.

3. Berdasarkan **Tabel 2 (`FormGudang`)**, pengambilan data dari basis data MySQL dilakukan menggunakan objek perintah `MySqlCommand` dan pembaca data `MySqlDataReader`.
   a. Jelaskan perbedaan fungsi antara method `ExecuteReader()` dan `ExecuteNonQuery()` pada objek `MySqlCommand`.
   b. Tuliskan contoh perulangan `while (reader.Read())` untuk membaca data hasil kueri dan memasukkan nilai kolom `"nama_bahan"` serta `"harga_satuan"` ke dalam baris komponen `dgvBahan` menggunakan method `Rows.Add()`!

4. Berdasarkan komponen pada **Tabel 2 (`FormGudang`)**, ketika baris tabel diklik: Tuliskan potongan kode pada event `dgvBahan_CellClick` (dengan pengecekan `if (e.RowIndex >= 0)`) untuk memindahkan data baris terpilih ke form:
   a. Kolom `"nama_bahan"` ke `txtNamaBahan.Text`.
   b. Kolom `"harga_satuan"` ke `txtHarga.Text`.

5. Berdasarkan kolom `stok` dan `batas_minimum` pada **Tabel 2 (`FormGudang`)**, tuliskan kode percabangan C# (`if-else`) untuk mengevaluasi variabel `int stok` dan `int batasMinimum`:
   a. Jika `stok <= batasMinimum`, ubah `lblStatus.Text` menjadi **"Kritis / Perlu Restock"** dan warna teks `ForeColor` menjadi `Color.Red`.
   b. Jika tidak, ubah teks menjadi **"Stok Aman"** dan warna teks menjadi `Color.Green`.

---

## IV. PEDOMAN PENSKORAN & KUNCI JAWABAN (GURU)

| No | Kriteria Kunci Jawaban | Skor |
| :---: | :--- | :---: |
| **1** | a. `this.Hide()` menyembunyikan form aktif tanpa mematikan objeknya di RAM.<br>b. `FormDashboard d = new FormDashboard(); d.Show(); this.Hide();`<br>c. `MessageBox.Show("Login Berhasil !", "Info", MessageBoxButtons.OK, MessageBoxIcon.Information);` | 20 |
| **2** | `if (string.IsNullOrWhiteSpace(txtUsername.Text) \|\| string.IsNullOrWhiteSpace(txtPassword.Text)) { MessageBox.Show("Semua field wajib diisi !", "Peringatan", MessageBoxButtons.OK, MessageBoxIcon.Warning); txtUsername.Focus(); return; }` | 20 |
| **3** | a. `ExecuteReader()` mengeksekusi kueri `SELECT` dan menghasilkan objek `MySqlDataReader` untuk membaca data baris per baris.<br>`ExecuteNonQuery()` mengeksekusi kueri manipulasi data (`INSERT`/`UPDATE`/`DELETE`) tanpa mengembalikan result set baris data.<br>b. `while (reader.Read()) { dgvBahan.Rows.Add(reader["nama_bahan"].ToString(), reader["harga_satuan"].ToString()); }` | 20 |
| **4** | `if (e.RowIndex >= 0) { DataGridViewRow r = dgvBahan.Rows[e.RowIndex]; txtNamaBahan.Text = r.Cells["nama_bahan"].Value.ToString(); txtHarga.Text = r.Cells["harga_satuan"].Value.ToString(); }` | 20 |
| **5** | `if (stok <= batasMinimum) { lblStatus.Text = "Kritis / Perlu Restock"; lblStatus.ForeColor = Color.Red; } else { lblStatus.Text = "Stok Aman"; lblStatus.ForeColor = Color.Green; }` | 20 |
| **TOT** | **Skor Maksimum Kumulatif** | **100** |
