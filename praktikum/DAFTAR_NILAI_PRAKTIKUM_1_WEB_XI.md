# DAFTAR NILAI UJIAN PRAKTIKUM 1 (PEMROGRAMAN WEB PHP)
**Kelas:** XI-PPLG (Rekayasa Perangkat Lunak)  
**Mata Pelajaran:** Pemrograman Web dan Perangkat Bergerak  
**Materi Uji:** Autentikasi Member, Enkripsi/Hash, Validasi Form & Proteksi Dashboard (`db_kopi_member` / `tb_pelanggan`)  
**Standar KKM:** 75  
**Waktu Pemeriksaan:** 20 November 2026  

---

## 1. REKAPITULASI NILAI KELAS XI (6 SISWA)

| No | NIS | Nama Siswa | Status Pengumpulan | Nilai | Status KKM | Ringkasan Evaluasi & Catatan |
| :---: | :---: | :--- | :---: | :---: | :---: | :--- |
| 1 | `0097288321` | **Abdullah Muqbil Ghanim Alghanim** | Dikumpulkan (ID: 85) | **90** | **TUNTAS** | Terbaik di kelas. Validasi lengkap, proteksi Dashboard presisi, data dinamis lengkap. Redirect login membal via login.php. |
| 2 | `0111655433` | **Ikhsan Abdurrahman** | Dikumpulkan (ID: 84) | **85** | **TUNTAS** | Alur lengkap, proteksi Dashboard & Logout berfungsi baik, binding data disiapkan. Ada typo kurung pada `ctype_digit`. |
| 3 | `0083201381` | **Muhammad Rahlil Al Rizki** | Dikumpulkan (ID: 83) | **80** | **TUNTAS** | Login mendukung hash & MD5 dummy. Proteksi Dashboard terbalik (`isset`), akun nonaktif belum dicek, data masih statis. |
| 4 | `0099864406` | **rafka anaya sefrizal** | Dikumpulkan (ID: 87) | **72** | **REMEDIAL** | Register, proteksi Dashboard & Logout berfungsi baik. Salah di logika Login: percabangan `password_verify` terbalik. |
| 5 | `0163965173` | **Bintang Alanis Nuryanti** | Dikumpulkan (ID: 86) | **20** | **REMEDIAL** | File koneksi kosong tanpa PDO, register belum ada INSERT, login terdapat fatal syntax error blok try tanpa catch. |
| 6 | `0092165080` | **Arvand Esfandiar** | Belum Mengumpulkan | **0** | **BELUM KUMPUL** | Belum ada rekaman link pengumpulan di sistem portal praktikum. |

---

## 2. DETAIL EVALUASI & FEEDBACK TO-THE-POINT SISWA

### 1. Abdullah Muqbil Ghanim Alghanim (NIS: 0097288321)
- **Status Pengumpulan:** Dikumpulkan di Web Portal (ID Pengumpulan: 85)
- **Waktu Pengiriman:** 20 November 2026, 13:41:08
- **Tautan Repositori:** https://github.com/abdullmga/PRAKTIKUM1_WEB_0097288321_ABDULLAH
- **Nilai:** **90 / 100** (TUNTAS - Nilai Tertinggi)
- **Feedback Guru (To-The-Point):**
  > *"Sangat baik, validasi form, penolakan akun nonaktif, proteksi Dashboard, dan tampilan data dinamis berjalan presisi. Catatan: pada Login sukses redirect mengarah ke `login.php` (membal) bukan langsung ke `dashboard.php`, dan belum menangani hash MD5 bawaan data dummy. Pertahankan prestasinya!"*

---

### 2. Ikhsan Abdurrahman (NIS: 0111655433)
- **Status Pengumpulan:** Dikumpulkan di Web Portal (ID Pengumpulan: 84)
- **Waktu Pengiriman:** 20 November 2026, 13:31:17
- **Tautan Repositori:** https://github.com/Ikhsanculers/PRAKTIKUM1_WEB_0111655433_IKHSAN_ABDURRAHMAN.git
- **Nilai:** **85 / 100** (TUNTAS)
- **Feedback Guru (To-The-Point):**
  > *"Alur Register, Login, proteksi Dashboard, dan Logout berjalan sangat baik. Salah di Login: belum menyimpan sesi `nama_lengkap` dan `no_hp` sehingga data di Dashboard tidak muncul, serta ada kesalahan tanda kurung pada fungsi `ctype_digit` di Register. Perbaiki ke depannya."*

---

### 3. Muhammad Rahlil Al Rizki (NIS: 0083201381)
- **Status Pengumpulan:** Dikumpulkan di Web Portal (ID Pengumpulan: 83)
- **Waktu Pengiriman:** 20 November 2026, 13:30:09
- **Tautan Repositori:** https://github.com/alrzkyy/PraktikumPHPJumat/
- **Nilai:** **80 / 100** (TUNTAS)
- **Feedback Guru (To-The-Point):**
  > *"Login dan Register ke database sudah berjalan baik termasuk verifikasi hash. Salah di proteksi Dashboard (logika sesi terbalik `isset` seharusnya `!isset`), akun nonaktif belum dicek di Login, dan data pengguna di Dashboard masih statis. Perbaiki ke depannya."*

---

### 4. rafka anaya sefrizal (NIS: 0099864406)
- **Status Pengumpulan:** Dikumpulkan di Web Portal (ID Pengumpulan: 87)
- **Waktu Pengiriman:** 20 November 2026, 14:12:25
- **Tautan Repositori:** https://github.com/rafkkaanayasefrizal-ship-it/uprak-rafka.git
- **Nilai:** **72 / 100** (REMEDIAL)
- **Catatan Audit Khusus:**
  - Kode registrasi pada riwayat commit sebelumnya (`475619b`) sudah berfungsi penuh menyimpan hash dinamis `password_hash($password, PASSWORD_DEFAULT)`.
  - Penulisan hardcode `'admin12'` pada commit `955c29b` merupakan uji coba mandiri siswa saat *troubleshooting* login yang gagal.
  - Penyebab utama kegagalan login terletak pada **percabangan logika `password_verify` yang terbalik**: ketika kata sandi cocok (`true`), kode justru masuk ke blok `$error = 'Password salah'`, sedangkan jika kata sandi salah (`false`), kode justru masuk ke blok sukses login ke dashboard.
  - Proteksi `dashboard.php` dan berkas `logout.php` sudah berfungsi dengan baik.
- **Feedback Guru (To-The-Point):**
  > *"Register, proteksi Dashboard, dan Logout sudah berjalan dengan baik. Salah di logika Login: percabangan `password_verify` terbalik (saat kata sandi cocok justru memunculkan error 'Password salah', sedangkan jika salah justru lolos ke Dashboard). Perbaiki ke depannya."*

---

### 5. Bintang Alanis Nuryanti (NIS: 0163965173)
- **Status Pengumpulan:** Dikumpulkan di Web Portal (ID Pengumpulan: 86)
- **Waktu Pengiriman:** 20 November 2026, 13:44:04
- **Tautan Repositori:** https://github.com/alanisbintang77/uprak1.git
- **Nilai:** **20 / 100** (REMEDIAL)
- **Feedback Guru (To-The-Point):**
  > *"Salah mendasar: berkas `koneksi.php` belum dibuat koneksi ke MySQL, `login.php` gagal berjalan karena galat sintaks fatal PHP (blok `try` tanpa `catch`), dan form Register belum ada query INSERT database. Perbaiki ke depannya."*

---

### 6. Arvand Esfandiar (NIS: 0092165080)
- **Status Pengumpulan:** Belum Mengumpulkan
- **Tautan Repositori:** -
- **Nilai:** **0 / 100** (BELUM KUMPUL)
- **Feedback Guru (To-The-Point):**
  > *"Belum ada rekaman repositori atau pengumpulan tugas di portal praktikum."*

---

## 3. STATISTIK KELAS XI-PPLG (PRAKTIKUM 1 WEB)
- **Total Siswa Terdaftar:** 6 Siswa
- **Total Siswa Mengumpulkan:** 5 Siswa (83,3%)
- **Total Siswa Belum Mengumpulkan:** 1 Siswa (Arvand Esfandiar - 16,7%)
- **Jumlah Siswa Tuntas (>= 75):** 3 Siswa (Abdullah: 90, Ikhsan: 85, Rahlil: 80)
- **Jumlah Siswa Remedial (< 75):** 2 Siswa (Rafka: 72, Bintang: 20)
- **Rata-rata Nilai Siswa Mengumpulkan:** 69,40
