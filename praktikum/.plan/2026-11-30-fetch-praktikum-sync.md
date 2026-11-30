# RENCANA IMPLEMENTASI: PERINTAH `fetch-praktikum` (SINKRONISASI DUA ARAH GOOGLE DRIVE ↔ HTDOCS)

**Tanggal:** 30 November 2026  
**Status:** Selesai Diimplementasikan  
**Target Direktori:**
- **Path Asli (Google Drive):** `G:\My Drive\NITIP\be_good_teacher\praktikum`
- **Path Web Server Lokal:** `C:\xampp\htdocs`

---

## 1. Tujuan & Ruang Lingkup

### Tujuan
Menyediakan perintah **`fetch-praktikum`** untuk melakukan sinkronisasi dua arah (*bidirectional sync*) antara folder asli proyek di Google Drive (`G:\My Drive\NITIP\be_good_teacher\praktikum`) dan folder kerja server lokal (`C:\xampp\htdocs`), sehingga setiap pembaruan berkas di salah satu lokasi otomatis terambil ke lokasi lainnya secara aman.

### Temuan Awal Perbandingan Kedua Folder (30 November 2026)
- **Hanya di Google Drive (`7` berkas):** Folder `pas/` (`README.md`, 3 soal essay PAS XI, 3 soal essay PAS XII).
- **Hanya di `C:\xampp\htdocs` (`67` berkas):** Folder `.plan/` (21 dokumen), 7 berkas rekap/draft nilai (`DAFTAR_NILAI_*.md` & `DRAFT_NILAI_RAPOT_*.md`), 37 berkas unggahan siswa (`src/uploads/JWB_*.sql`), `xi/remedial/DATABASE/SOAL_REMEDIAL_DATABASE_XI.md`, serta `xii/remedial/WEB_LARAVEL/SOAL_REMEDIAL_WEB_LARAVEL_XII.md` & `database_kunjungan.sql`.
- **Berbeda isi (`1` berkas):** `src/config/soal_catalog.php` (`htdocs` lebih baru: `2026-11-30 10:09:51` vs Google Drive `05:41:20`).
- **Folder khusus lokal `htdocs` (dikecualikan dari sync):** `praktikum/`, `test/`, `.sync_backup/`, `desktop.ini`.

---

## 2. Kebutuhan Sistem & Dependensi

- **Runtime:** Python 3.x (`python` sudah tersedia di `PATH`) & PHP (`C:\xampp\php\php.exe`).
- **Lokasi Command Global:** `C:\Users\Client\bin\` (ditambahkan ke Windows User `PATH` agar perintah `fetch-praktikum` dapat dipanggil dari CMD, PowerShell, maupun Git Bash di direktori mana pun).
- **Skill / Perintah Agen (Opsional Terintegrasi):** `.agents/skills/fetch-praktikum/SKILL.md` di workspace `C:\xampp\htdocs` agar instruksi `fetch-praktikum` di chat agen langsung mengeksekusi skrip sinkronisasi ini.

---

## 3. Rancangan Teknis / Arsitektur & Struktur Berkas

### A. Struktur Berkas Baru
```text
C:\Users\Client\bin\
├── fetch-praktikum.py      # Mesin sinkronisasi dua arah + pencatat state + backup
├── fetch-praktikum.cmd     # Launcher Windows CMD / PowerShell
└── fetch-praktikum         # Launcher Git Bash / sh

C:\Users\Client\.gemini\cache\
└── fetch_praktikum_state.json   # Manifest hash & timestamp sinkronisasi terakhir

C:\xampp\htdocs\.agents\skills\fetch-praktikum\
└── SKILL.md                # Definisi perintah/skill agen untuk `fetch-praktikum`
```

### B. Logika Sinkronisasi Dua Arah (`fetch-praktikum`)
1. **Pengecualian (*Excludes*):** Mengabaikan folder `praktikum/`, `test/`, `.git/`, `.agents/`, `.sync_backup/`, `node_modules/`, `vendor/`, serta berkas `desktop.ini`, `Thumbs.db`, `.DS_Store`, `~$*`.
2. **Pembandingan Berbasis Hash SHA-256 + State Manifest:**
   - **File baru di salah satu sisi:** Disalin langsung ke sisi lainnya (*preserve timestamp*).
   - **Berubah di satu sisi saja (dibandingkan manifest terakhir):** Disalin dari sisi yang berubah ke sisi lainnya.
   - **Berubah di kedua sisi secara bersamaan (konflik) atau sync awal dengan isi berbeda:** Versi dengan waktu modifikasi (*mtime*) lebih baru disalin ke sisi satunya, **setelah** menyimpan salinan cadangan versi lama ke `C:\Users\Client\.gemini\cache\fetch_praktikum_backup\<timestamp>\`.
3. **Opsi CLI:**
   - `fetch-praktikum` : Jalankan sinkronisasi dua arah dan tampilkan ringkasan berkas disalin/diperbarui.
   - `fetch-praktikum --dry-run` : Simulasi tanpa mengubah berkas apa pun.
4. **Auto-Sync Katalog Soal:** Jika `src/config/soal_catalog.php` di `C:\xampp\htdocs` mengalami pembaruan saat sinkronisasi, skrip otomatis menjalankan `php -l` dan memicu `syncSoalCatalog()` ke MySQL `db_lab_praktikum`.

---

## 4. Tahapan Eksekusi Bertahap

- [x] **Fase 1:** Membuat skrip `C:\Users\Client\bin\fetch-praktikum.py` beserta launcher `fetch-praktikum.cmd` dan `fetch-praktikum`, lalu menambahkan `C:\Users\Client\bin` ke User `PATH`.
- [x] **Fase 2:** Menambahkan skill lokal `C:\xampp\htdocs\.agents\skills\fetch-praktikum\SKILL.md` dan aturan singkat di `AGENTS.md` agar perintah `fetch-praktikum` dikenali baik lewat terminal maupun chat agen.
- [x] **Fase 3:** Menjalankan uji coba `fetch-praktikum --dry-run` terlebih dahulu untuk memverifikasi daftar sinkronisasi (`pas/` ke `htdocs`, dan berkas baru/revisi `htdocs` ke Google Drive).
- [x] **Fase 4:** Menjalankan `fetch-praktikum` aktual, memverifikasi integritas kedua direktori & MySQL (`soal_catalog.php`), dan menandai seluruh fase selesai.

---

## 5. Analisis Risiko & Mitigasi

| Risiko | Dampak | Mitigasi |
| :--- | :--- | :--- |
| Folder Google Drive (`G:\My Drive\...`) belum ter-mount saat perintah dijalankan | Gagal baca/tulis atau dianggap semua file terhapus | Skrip wajib memvalidasi `os.path.isdir(G_ROOT)` dan `os.path.isdir(H_ROOT)` sebelum memproses; jika salah satu tidak ditemukan, eksekusi dibatalkan dengan pesan error jelas. |
| Terjadi konflik perubahan di kedua folder secara bersamaan | Kehilangan perubahan lama | Selalu menyimpan salinan cadangan (*backup*) versi yang tertimpa ke `C:\Users\Client\.gemini\cache\fetch_praktikum_backup\` sebelum menimpa. |
| Folder non-proyek di `htdocs` (`praktikum/`, `test/`) ikut tersalin ke Google Drive | Mengotori folder asli Google Drive | Daftar `EXCLUDE_TOP_DIRS` memblokir `praktikum`, `test`, `.agents`, `.git`, dll. secara eksplisit. |
