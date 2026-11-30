# Rencana: Penambahan Panduan Commit & Push GitHub (VS Code & Visual Studio Community)

**Tanggal:** 2026-11-18  
**Status Dokumen:** Selesai Diimplementasikan (Fully Verified)  
**Terkait:** Penambahan Bagian Panduan Commit & Push di `src/views/petunjuk_lab.php` dan `praktikum/src/views/petunjuk_lab.php`  

---

## 1. Tujuan & Ruang Lingkup

### Latar Belakang:
Setelah menyelesaikan prosedur pembersihan akun, siswa di laboratorium sering kali bingung mengenai cara melakukan `git commit` dan `git push` secara mandiri dari dalam aplikasi editor/IDE mereka. Kebutuhan ini terbagi menjadi dua kelompok praktikum:
1. **Siswa Praktikum Web (PHP / Laravel):** Menggunakan **Visual Studio Code**.
2. **Siswa Praktikum Desktop (C# WinForms):** Menggunakan **Visual Studio Community 2022/2026**.

Selain itu, lembar soal praktikum telah menetapkan aturan wajib: **Commit & Push periodik minimal setiap 30 menit sekali** dengan pesan yang relevan (*meaningful message*). Menambahkan panduan praktis ini di halaman petunjuk lab akan menjadi referensi resmi siswa selama ujian berlangsung.

### Ruang Lingkup Perubahan:
1. Menambahkan seksi baru berjudul **"Panduan Alur Kerja: Tata Cara Commit & Push Berkala ke GitHub"** pada halaman [src/views/petunjuk_lab.php](file:///c:/xampp/htdocs/src/views/petunjuk_lab.php) dan [praktikum/src/views/petunjuk_lab.php](file:///c:/xampp/htdocs/praktikum/src/views/petunjuk_lab.php).
2. Menyajikan instruksi terperinci untuk 2 lingkungan:
   - **Metode A: Visual Studio Code (GUI & Shortcut)**
   - **Metode B: Visual Studio Community (GUI & Git Changes)**
   - **Metode C (Alternatif): Terminal / CLI Git Cepat**
3. Mengintegrasikan contoh format pesan commit yang baik (*meaningful commit message*) sesuai standar ujian lab.

---

## 2. Kebutuhan Sistem & Komponen UI

- **Berkas Target:**
  - `c:\xampp\htdocs\src\views\petunjuk_lab.php`
  - `c:\xampp\htdocs\praktikum\src\views\petunjuk_lab.php`
- **Komponen UI:**
  - Grid 2-kolom / Kartu berdampingan (*Dual-Engine UI Card*) untuk membedakan panduan VS Code vs Visual Studio Community.
  - Shortcut keyboard `<kbd>` (<kbd>Ctrl + Shift + G</kbd>, <kbd>Ctrl + 0, Ctrl + G</kbd>, <kbd>Ctrl + Enter</kbd>).
  - Code block blok terminal untuk sintaks CLI Git.
  - Callout alert informasi aturan 30 menit.

---

## 3. Rancangan Teknis & Struktur Antarmuka

```mermaid
flowchart TD
    A["Siswa Menyelesaikan Sebagian Fitur Kode (Interval 30 Menit)"] --> B{"Editor yang Digunakan?"}
    B -- "VS Code (Praktikum Web)" --> C["1. Buka Tab Source Control (Ctrl + Shift + G)<br>2. Stage All Changes (+)<br>3. Tulis Pesan Commit Relevan<br>4. Klik 'Commit' (Ctrl+Enter)<br>5. Klik 'Sync Changes' / 'Push'"]
    B -- "VS Community (Praktikum Desktop C#)" --> D["1. Buka Jendela Git Changes (Ctrl + 0, Ctrl + G)<br>2. Stage Changes (+)<br>3. Tulis Pesan Commit Relevan<br>4. Klik 'Commit All and Push' (atau Git -> Push)<br>5. Autentikasi GitHub di browser jika diminta"]
    B -- "Terminal / CLI Git" --> E["1. git add .<br>2. git commit -m 'feat: deskripsi'<br>3. git push origin main"]
    C --> F["✅ Progres Tersimpan & Terekam di GitHub untuk Audit Penguji"]
    D --> F
    E --> F
```

### Rincian Konten Panduan:

#### 1. Melalui Visual Studio Code (Praktikum Web)
- Buka panel **Source Control** dengan klik ikon cabang di sidebar kiri atau tekan shortcut <kbd>Ctrl + Shift + G</kbd>.
- Sorot judul **Changes**, klik tanda plus (➕) atau **Stage All Changes** untuk memasukkan seluruh perubahan berkas.
- Ketik pesan commit deskriptif di kotak teks pesan (contoh: `feat: membuat form login dan validasi request`).
- Klik tombol centang (✔) **Commit** (atau tekan <kbd>Ctrl + Enter</kbd>).
- Klik tombol **Sync Changes** di kiri bawah atau klik menu tiga titik (...) &rarr; **Push** untuk mengunggah ke repositori GitHub.

#### 2. Melalui Visual Studio Community (Praktikum Desktop C#)
- Buka jendela **Git Changes** melalui menu atas: **View &rarr; Git Changes** atau tekan shortcut <kbd>Ctrl + 0, Ctrl + G</kbd>.
- Pastikan berkas form C# (`.cs`, `.Designer.cs`) terlihat di daftar **Changes**. Klik ikon tambah (➕) untuk *Stage All*.
- Masukkan pesan commit yang relevan pada kotak teks (contoh: `feat: implementasi form login dan validasi database`).
- Klik tombol panah dropdown di samping tombol *Commit* dan pilih **Commit All and Push** (atau klik *Commit All*, lalu klik tombol panah atas ⬆️ **Push**).
- Jika baru pertama kali push, browser akan membuka jendela otentikasi GitHub untuk memberikan izin.

#### 3. Jalur Cepat Terminal / Command Prompt
- `git add .`
- `git commit -m "feat: deskripsi perubahan kode"`
- `git push`

---

## 4. Tahapan Eksekusi Bertahap (Checklist Fase 1–4)

- [x] **Fase 1: Perancangan Tata Letak & Markup HTML**
  - [x] Desain kontainer dua kolom (Visual Studio Code & Visual Studio Community) dengan layout fleksibel dan responsif.
  - [x] Tambahkan badge penanda khusus untuk masing-masing editor.

- [x] **Fase 2: Implementasi pada `src/views/petunjuk_lab.php`**
  - [x] Tambahkan seksi panduan commit & push sebelum tombol konfirmasi bawah.
  - [x] Masukkan instruksi GUI langkah per langkah, shortcut tombol, dan contoh pesan commit.
  - [x] Berikan banner pengingat aturan commit berkala 30 menit.

- [x] **Fase 3: Sinkronisasi ke `praktikum/src/views/petunjuk_lab.php`**
  - [x] Sinkronkan seluruh markup baru ke salinan berkas di folder `praktikum/`.

- [x] **Fase 4: Verifikasi & Validasi**
  - [x] Lakukan pemeriksaan sintaks PHP (`php -l`).
  - [x] Pastikan tampilan rapi di layar monitor tanpa overflow.

---

## 5. Analisis Risiko & Mitigasi

| Potensi Risiko | Tingkat Risiko | Mitigasi |
| :--- | :---: | :--- |
| Siswa bingung antara langkah pembersihan akun (sebelum ujian) dengan langkah commit-push (saat ujian) | **Sedang** | Pisahkan secara visual dengan judul seksi yang tegas: Bagian A (Prosedur Pembersihan Akun Sebelum Ujian) dan Bagian B (Panduan Teknis Commit & Push Sepanjang Ujian). |
| Konflik branch atau penolakan push | **Rendah** | Tambahkan tips sederhana untuk melakukan pull atau memeriksa pesan error jika push tertolak. |

---

## Konfirmasi Persetujuan (Approval Gate)
Harap tinjau dokumen rencana di atas. Berikan masukan/revisi, atau konfirmasi dengan **"Lanjutkan" / "Eksekusi"** untuk memulai implementasi kode.
