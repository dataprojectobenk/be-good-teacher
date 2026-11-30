# DAFTAR NILAI UJIAN PRAKTIKUM 1 (PEMROGRAMAN DESKTOP C# WINFORMS)
**Kelas:** XII-PPLG (Rekayasa Perangkat Lunak)  
**Mata Pelajaran:** Pemrograman Desktop (C# WinForms)  
**Materi Uji:** Registrasi Petugas Apotek, Login, dan Proteksi Form Operasional Apotek (`db_apotek_petugas` / `tb_apoteker`)  
**Standar KKM:** 75  
**Waktu Pemeriksaan:** 18 November 2026  

---

## 1. REKAPITULASI NILAI KESELURUHAN (17 SISWA)

| No | NIS | Nama Siswa | Status Pengumpulan | Nilai | Status KKM | Ringkasan Evaluasi & Catatan |
| :---: | :---: | :--- | :---: | :---: | :---: | :--- |
| 1 | `242507008` | **Fahrizal Rakha Gunawan** | Dikumpulkan | **92** | **TUNTAS** | Sempurna. FormRegister, FormLogin, & proteksi session Dashboard berjalan mulus. |
| 2 | `242507007` | **Dimas Ghifari Azhar Maulana** | Dikumpulkan | **76** | **TUNTAS** | Login & Register MySQL berjalan baik. Ada typo perbandingan objek di validasi password. |
| 3 | `242507005` | **Azril Rizkiansyah** | Dikumpulkan | **65** | **REMEDIAL** | Login MySQL berjalan. Register kurang kolom `nama_petugas` (NOT NULL) & tanda `@`. Dashboard kosong. |
| 4 | `2425070123` | **Rais Prayata Wgn** | Dikumpulkan | **65** | **REMEDIAL** | Login & query Register ada. Salah validasi perbandingan objek dan cek panjang terbalik. Dashboard kosong. |
| 5 | `242507012` | **Rahmadika zikri** | Dikumpulkan | **55** | **REMEDIAL** | Logika login terbalik (`!reader.Read()`), Register kurang kolom `nama_petugas`, Dashboard kosong. |
| 6 | `0092726620` | **Muhamad Rifqi s** | Dikumpulkan | **50** | **REMEDIAL** | ListBox SOP disiapkan di Dashboard. Salah sintaks query login: `SELECT @username,@password, FORM`. |
| 7 | `242507009` | **Fida Fatah kabalhu** | Dikumpulkan | **48** | **REMEDIAL** | Validasi ada. MySqlConnection tanpa connection string, panggil konstruktor yang belum ada, Register belum INSERT. |
| 8 | `3093595948` | **ARYA PANCA NAGARA** | Dikumpulkan | **48** | **REMEDIAL** | Login MySQL jalan. Register memuat kolom non-existent `Konfirmasipassword` & kurang `nama_petugas`. Dashboard kosong. |
| 9 | `252607003` | **rafif muhammad fairuzizuan** | Dikumpulkan | **45** | **REMEDIAL** | Logika login terbalik (`!reader.Read()`), Register error titik koma & jumlah kolom tidak cocok. |
| 10 | `0096879959` | **aldiansyah** | Dikumpulkan | **45** | **REMEDIAL** | Connection string typo `password='database`, nama tabel salah (`tb_apotek`), Register memuat `konfirmasi_password`. |
| 11 | `242507105` | **Wika Bima Santoso** | Dikumpulkan | **45** | **REMEDIAL** | Dashboard dibuka sebelum login, connection string Register pakai koma bukan titik koma. |
| 12 | `0081980338` | **Muhamad Rafael** | Dikumpulkan | **40** | **REMEDIAL** | Event login di TextChanged, ada titik koma setelah if, query salah ketik `FORM tb_apoteker`. |
| 13 | `0096854597` | **Muhamad Ilham Aziz Maulana** | Dikumpulkan | **40** | **REMEDIAL** | Login typo `usernsme`. Register beda jumlah kolom dan MySqlCommand keliru menerima objek koneksi. |
| 14 | `0085361615` | **Siti Aminah** | Dikumpulkan | **40** | **REMEDIAL** | Login sintaks koma ganda `,,`, MySqlConnection kosong, kolom `role` tertulis `jabatan`. Register belum INSERT. |
| 15 | `00094478877` | **Tita** | Dikumpulkan | **30** | **REMEDIAL** | Login belum ada query database, Register terdapat syntax error koma ganda `,,` dan kelas koneksi hilang. |
| 16 | `0094448607` | **M. Arfal Kautsar** | Dikumpulkan | **30** | **REMEDIAL** | Belum ada integrasi database. Tombol Login & Register hanya validasi lokal tanpa query SQL. |
| 17 | `3080277728` | **Ryanza Aulia Pratama** | Dikumpulkan | **25** | **REMEDIAL** | Proyek gagal compile (syntax error pada `Form1.cs` baris 23 dan penutupan kurawal di `register.cs`). |

---

## 2. DETAIL EVALUASI & FEEDBACK TO-THE-POINT SISWA

### 1. Fahrizal Rakha Gunawan (NIS: 242507008)
- **Tautan Repositori:** https://github.com/fahrizalrakhagunawan/PRAKTIKUM1_DESKTOP_XII_0084581679_FAHRIZALRAKHAGUNAWAN.git
- **Nilai:** **92 / 100** (TUNTAS)
- **Feedback Guru:**
  > *"Sangat bagus, alur Login, Register, dan proteksi sesi Dashboard berjalan sempurna. Catatan: ListBox SOP obat di Dashboard belum diisi. Pertahankan prestasinya!"*

---

### 2. Dimas Ghifari Azhar Maulana (NIS: 242507007)
- **Tautan Repositori:** https://github.com/dim4ss/PRAKTIKUM_DESKTOP_XII_242507007_DIMASGHIFARI.git
- **Nilai:** **76 / 100** (TUNTAS)
- **Feedback Guru:**
  > *"Alur Login dan Register sudah berjalan dengan baik ke database. Salah di perbandingan password (membandingkan objek `textpw == textkonfirpw`, seharusnya `.Text`) dan ListBox SOP obat di Dashboard belum dibuat. Perbaiki ke depannya."*

---

### 3. Azril Rizkiansyah (NIS: 242507005)
- **Tautan Repositori:** https://github.com/azrilrizkiansyah/PRAKTIKUM1_DESKTOP_XII_242507005_AzrillRizkiansyah.git
- **Nilai:** **65 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Login sudah terhubung ke database. Salah di query Register: kolom `nama_petugas` belum dimasukkan dan variabel role kurang tanda `@`, serta FormDashboard masih kosong. Perbaiki ke depannya."*

---

### 4. Rais Prayata Wgn (NIS: 2425070123)
- **Tautan Repositori:** https://github.com/raispewe13/PRAKTIKUM1_DESKTOP_XII_242507013_Rais-Prayata-Wiguna.git
- **Nilai:** **65 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Login dan query insert Register sudah lengkap ke tabel apoteker. Salah di validasi konfirmasi (membandingkan objek TextBox, seharusnya `.Text`), cek panjang password terbalik (`> 6`), dan FormDashboard masih kosong. Perbaiki ke depannya."*

---

### 5. Rahmadika zikri (NIS: 242507012)
- **Tautan Repositori:** https://github.com/zikzz76/PRAKTIKUM1_DESKTOP_XII_242507012_RAHMADIKA.git
- **Nilai:** **55 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Kerangka form dan koneksi database sudah ada. Salah di logika Login (tertulis `!reader.Read()` sehingga terbalik), query insert kurang kolom `nama_petugas`, dan FormDashboard masih kosong. Perbaiki ke depannya."*

---

### 6. Muhamad Rifqi s (NIS: 0092726620)
- **Tautan Repositori:** https://github.com/rifqi141209/PRAKTIKUM-DESKTOP-XII-0092726620-Muhamadrifqis.git
- **Nilai:** **50 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Desain form dan ListBox SOP sudah disiapkan. Salah di sintaks query Login: tertulis `FORM` (seharusnya `FROM`), koma berlebih, dan tidak menggunakan nama kolom tabel yang benar. Perbaiki ke depannya."*

---

### 7. Fida Fatah kabalhu (NIS: 242507009)
- **Tautan Repositori:** https://github.com/PennNotfound/PRAKTIKUM1_DESKTOP_XII_242507009_Fida.git
- **Nilai:** **48 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Kerangka form dan validasi ada. Salah di Login: objek MySqlConnection belum diberi connection string dan memanggil konstruktor dashboard yang belum dibuat, serta Register belum ada perintah INSERT database. Perbaiki ke depannya."*

---

### 8. ARYA PANCA NAGARA (NIS: 3093595948)
- **Tautan Repositori:** https://github.com/aryapancanagara05/PRAKTIKUM_DEKSTOP_XII_3093595948_ARYA-PANCA-NAGARA.git
- **Nilai:** **48 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Login ke database sudah berjalan. Salah di Register: query INSERT memuat kolom Konfirmasipassword yang tidak ada di tabel dan kurang kolom nama_petugas, serta FormDashboard masih kosong. Perbaiki ke depannya."*

---

### 9. rafif muhammad fairuzizuan (NIS: 252607003)
- **Tautan Repositori:** https://github.com/ziroone12/PRAKTIKUM1_DESKTOP_XII_0089932125_FAIRUZ.git
- **Nilai:** **45 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Salah di Login: logika reader terbalik (!reader.Read()) dan koneksi belum diinisialisasi. Pada Register ada error titik koma serta jumlah kolom query tidak cocok dengan values. Perbaiki ke depannya."*

---

### 10. aldiansyah (NIS: 0096879959)
- **Tautan Repositori:** https://github.com/aldiansyah-12/PRAKTIKUM1_DESKTOP_XII_NIS_ALDIANSYAH---Copy.git
- **Nilai:** **45 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Salah di connection string (tertulis password='database bukan titik koma), nama tabel salah (tb_apotek seharusnya tb_apoteker), dan query Register memuat kolom konfirmasi_password. Perbaiki ke depannya."*

---

### 11. Wika Bima Santoso (NIS: 242507105)
- **Tautan Repositori:** https://github.com/wikabimasantoso24-tech/PRAKTIKUM1_DESKTOP_XII_242507105_WIKABIMASANTOSO1.git
- **Nilai:** **45 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Salah di alur Login (dashboard terbuka sebelum login divalidasi), connection string Register menggunakan koma bukan titik koma, dan query insert kurang kolom `nama_petugas`. Perbaiki ke depannya."*

---

### 12. Muhamad Rafael (NIS: 0081980338)
- **Tautan Repositori:** https://github.com/rafaelzv770/ukk-spp-rpl-xii-0081980338-muhamad-rafael.git
- **Nilai:** **40 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Salah di peletakan event login (di TextChanged bukan tombol), tanda titik koma setelah `if(...)` yang membuat kode selalu terhenti, dan query salah ketik `FORM tb_apoteker`. Perbaiki ke depannya."*

---

### 13. Muhamad Ilham Aziz Maulana (NIS: 0096854597)
- **Tautan Repositori:** https://github.com/toek0604/WindowsFormsApp1.git
- **Nilai:** **40 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Salah di query Login: ada typo kolom usernsme (seharusnya username). Pada Register, jumlah kolom INSERT tidak sama dengan values dan objek MySqlCommand keliru menerima parameter string koneksi. Perbaiki ke depannya."*

---

### 14. Siti Aminah (NIS: 0085361615)
- **Tautan Repositori:** https://github.com/tyaaaaaaaaaaa/uprak11.git
- **Nilai:** **40 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Salah di Login: terdapat sintaks koma ganda (,,), koneksi database belum diinisialisasi, dan nama kolom role tertulis jabatan. Form Register belum ada perintah INSERT ke MySQL. Perbaiki ke depannya."*

---

### 15. Tita (NIS: 00094478877)
- **Tautan Repositori:** https://github.com/azahratita149-boop/uprak_00094478877_tita.git
- **Nilai:** **30 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Salah di integrasi database: Login belum melakukan query ke MySQL dan pada Register terdapat galat sintaks titik koma/koma ganda serta pemanggilan kelas koneksi yang belum ada. Perbaiki ke depannya."*

---

### 16. M. Arfal Kautsar (NIS: 0094448607)
- **Tautan Repositori:** https://github.com/kautsararfal4-star/-PRAKTIKUM1_DESKTOP_XII_0094448607_ARFAL.git
- **Nilai:** **30 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Salah di integrasi basis data: tombol Login dan Register belum melakukan koneksi maupun eksekusi query SQL ke database db_apotek_petugas. Perbaiki ke depannya."*

---

### 17. Ryanza Aulia Pratama (NIS: 3080277728)
- **Tautan Repositori:** https://github.com/xder414/upk-c-.git
- **Nilai:** **25 / 100** (REMEDIAL)
- **Feedback Guru:**
  > *"Terdapat galat sintaks kode C# yang menyebabkan proyek gagal dikompilasi (pada Form1 baris 23 dan penutupan kurung kurawal di register.cs). Perbaiki struktur kode saat sesi remedial."*

---

## 3. STATISTIK KELAS XII-PPLG (PRAKTIKUM 1 DESKTOP)
- **Total Siswa Terdaftar:** 17 Siswa
- **Total Siswa Mengumpulkan:** 17 Siswa (100%)
- **Total Siswa Belum Mengumpulkan:** 0 Siswa (0%)
- **Jumlah Siswa Tuntas (>= 75):** 2 Siswa (Fahrizal Rakha Gunawan - 92, Dimas Ghifari - 76)
- **Jumlah Siswa Remedial (< 75):** 15 Siswa
- **Rata-rata Nilai Kelas:** 47,00
