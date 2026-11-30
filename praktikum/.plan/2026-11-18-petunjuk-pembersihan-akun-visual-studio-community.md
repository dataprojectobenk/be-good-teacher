# Rencana: Penambahan Petunjuk Pembersihan Akun GitHub di Visual Studio Community 2026

**Tanggal:** 2026-11-18  
**Status Dokumen:** Selesai Diimplementasikan (Fully Verified)  
**Terkait:** Pembaruan Panduan Laboratorium (`petunjuk_lab.php`) untuk Praktikum Desktop C# WinForms  

---

## 1. Tujuan & Ruang Lingkup

### Latar Belakang:
Halaman panduan laboratorium saat ini ([src/views/petunjuk_lab.php](file:///c:/xampp/htdocs/src/views/petunjuk_lab.php)) baru memuat 3 langkah standar pembersihan akun:
1. Windows Credentials Manager
2. Visual Studio Code (khusus praktikum Web)
3. Setel identitas `git config` di terminal

Pada praktikum pemrograman **Desktop C# WinForms (Kelas XI dan XII)**, siswa menggunakan IDE **Visual Studio Community 2022/2026**. Visual Studio Community memiliki mekanisme penyimpanan akun GitHub internal (*Account Settings* dan *Git Credential Helper*) yang terpisah dari VS Code. Jika akun siswa sebelumnya di Visual Studio Community belum di-*sign out*, siswa yang melakukan push dari dalam Visual Studio Community berisiko mengunggah kode menggunakan akun siswa lain atau mengalami kegagalan otentikasi.

### Ruang Lingkup Perubahan:
1. Menambahkan kartu langkah panduan baru: **Langkah 3: Sign Out Akun GitHub di Visual Studio Community 2026 / 2022**.
2. Mengubah langkah terminal `git config` menjadi **Langkah 4**.
3. Memperbarui teks header ringkasan dan tombol konfirmasi di bawah halaman (*"Sudah Menyelesaikan 4 Langkah di Atas?"*).
4. Menerapkan pembaruan secara sinkron pada kedua berkas:
   - [src/views/petunjuk_lab.php](file:///c:/xampp/htdocs/src/views/petunjuk_lab.php) (Aplikasi aktif root)
   - [praktikum/src/views/petunjuk_lab.php](file:///c:/xampp/htdocs/praktikum/src/views/petunjuk_lab.php) (Subfolder praktikum)

---

## 2. Kebutuhan Sistem & Dependensi

- **Berkas Target:**
  - `c:\xampp\htdocs\src\views\petunjuk_lab.php`
  - `c:\xampp\htdocs\praktikum\src\views\petunjuk_lab.php`
- **Komponen UI:** Card container, badge status, list terurut `<ol>`, tombol shortcut `<kbd>`, dan callout tips `<div>` dengan styling CSS yang serasi dengan desain tema Lab Classroom RPL.

---

## 3. Rancangan Teknis & Struktur Antarmuka Baru

### Struktur Urutan 4 Langkah:
```mermaid
flowchart TD
    A["Siswa Duduk di Komputer Lab"] --> B["Langkah 1: Hapus Kredensial di Windows Credentials"]
    B --> C["Langkah 2: Sign Out GitHub di Visual Studio Code (Web Dev)"]
    C --> D["Langkah 3: Sign Out GitHub di Visual Studio Community (Desktop C#)"]
    D --> E["Langkah 4: Setel Identitas git config user.name & email"]
    E --> F["Konfirmasi: Buka Dashboard & Mulai Ujian Praktikum"]
```

### Rincian Konten Langkah 3 (Visual Studio Community):
1. **Pojok Kanan Atas IDE (Avatar Profil):**
   - Klik avatar profil atau nama akun di pojok kanan atas jendela Visual Studio (di samping tombol minimize/close).
   - Pilih menu **Account Settings...** (Pengaturan Akun).
2. **Hapus Akun GitHub Siswa Sebelumnya:**
   - Di bawah daftar **All Accounts** / **GitHub**, cari nama akun yang tertaut.
   - Klik opsi **Remove** (Hapus) lalu konfirmasi dengan tombol **Yes**.
   - Atau langsung klik tombol **Sign out** pada menu dropdown profil.
3. **Pembersihan Git Settings & Cache Visual Studio:**
   - Buka menu atas: **Git** &rarr; **Settings** (atau **Tools** &rarr; **Options** &rarr; **Source Control** &rarr; **Git Global Settings**).
   - Pastikan *User Name* dan *Email Address* diisi identitas pribadi siswa sendiri.
4. **Jendela Git Changes (<kbd>Ctrl + 0, Ctrl + G</kbd>):**
   - Buka jendela **Git Changes**. Saat melakukan *Commit* dan *Push* pertama ke GitHub, Visual Studio akan menampilkan jendela pop-up otentikasi browser. Masuklah menggunakan akun GitHub pribadi Anda.

---

## 4. Tahapan Eksekusi Bertahap (Checklist Fase 1–4)

- [x] **Fase 1: Penyusunan Markup HTML Langkah Visual Studio Community**
  - [x] Rancang blok `<div class="card">` untuk Langkah 3 dengan nomor urut lingkaran `3` berwarna khas.
  - [x] Beri badge keterangan `"Khusus Praktikum Desktop C#"`.
  - [x] Lengkapi instruksi langkah per langkah beserta tombol keyboard `<kbd>`.

- [x] **Fase 2: Implementasi pada `src/views/petunjuk_lab.php`**
  - [x] Perbarui teks pengantar header untuk menyebut Visual Studio Community.
  - [x] Sisipkan Langkah 3 Visual Studio Community setelah Langkah 2 VS Code.
  - [x] Ubah Langkah Git Terminal menjadi nomor `4`.
  - [x] Perbarui teks pada tombol konfirmasi bawah (*"Sudah Menyelesaikan 4 Langkah di Atas?"*).

- [x] **Fase 3: Sinkronisasi ke `praktikum/src/views/petunjuk_lab.php`**
  - [x] Terapkan perubahan yang sama persis pada salinan berkas di folder `praktikum/`.

- [x] **Fase 4: Verifikasi & Validasi**
  - [x] Jalankan `php -l` untuk memastikan tidak ada kesalahan sintaks PHP.
  - [x] Verifikasi keutuhan layout HTML dan styling kartu petunjuk.

---

## 5. Analisis Risiko & Mitigasi

| Potensi Risiko | Tingkat Risiko | Mitigasi |
| :--- | :---: | :--- |
| Siswa bingung membedakan antara VS Code dan Visual Studio Community | **Rendah** | Berikan label badge yang jelas: `Khusus Praktikum Web (VS Code)` dan `Khusus Praktikum Desktop C# (Visual Studio Community)`. |
| Layout halaman menjadi terlalu panjang di monitor lab | **Rendah** | Format instruksi dibuat ringkas, menggunakan poin-poin terstruktur dengan `<kbd>` shortcut dan callout tips yang ergonomis. |

---

## Konfirmasi Persetujuan (Approval Gate)
Harap tinjau dokumen rencana di atas. Berikan masukan/revisi, atau konfirmasi dengan **"Lanjutkan" / "Eksekusi"** untuk memulai implementasi kode.
