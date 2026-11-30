# DAFTAR NILAI UJIAN REMEDIAL (PEMROGRAMAN WEB LARAVEL)
## KELAS XII RPL / PPLG - TAHUN AJARAN 2026/2027

**Mata Pelajaran:** Pemrograman Web dan Perangkat Bergerak  
**Materi Uji:** Routing Dasar, Controller, Model Eloquent, Tampil Data, Tambah Data (Validasi Dasar), & Hapus Data (1 Tabel Sederhana)  
**Sesi Ujian:** Remedial Praktikum Web Laravel (Paket Soal ID 13 - Buku Antrean Kunjungan Pasien Apotek FarmaMedika)  
**Kriteria Ketuntasan Minimal (KKM):** 75 / 100  
**Tanggal Pelaksanaan:** 25 November 2026  
**Tanggal Evaluasi & Publikasi:** 30 November 2026  
**Status Evaluasi:** ✅ **Telah Dipublikasikan ke Basis Data Portal Lab (Persiapan Remedial Susulan)**

---

## 1. Rubrik Penilaian Teknis (Bobot Total: 100 Poin)

| Komponen Penilaian | Bobot | Indikator Kompetensi yang Dinilai |
| :--- | :---: | :--- |
| **1. Konfigurasi DB, `.env`, & Model** | 20 Poin | Database `db_apotek_remedial` terhubung tanpa error, Model `Kunjungan` mengarah tepat ke tabel `tb_kunjungan`, primary key `id_kunjungan`, serta `$fillable` lengkap. |
| **2. Routing & Tampil Data (`index`)** | 30 Poin | Rute berjalan tanpa typo, data tampil urut terbaru dengan nomor urut (`$loop->iteration`), badge status sesuai (`Menunggu`/`Selesai`), dan 2 kartu ringkasan akurat. |
| **3. Tambah Data & Validasi (`tambah`)** | 30 Poin | Form memakai `@csrf` dan `action` yang benar, validasi `required` berjalan dengan pesan error (`$errors->any()`), data tersimpan dengan status default `'Menunggu'`, dan flash message muncul. |
| **4. Hapus Data & Disiplin Git** | 20 Poin | Tombol Hapus menghapus baris yang dipilih dengan konfirmasi, serta terdapat minimal 3 commit berkala dengan pesan commit yang jelas. |

---

## 2. Ringkasan Statistik Hasil Remedial Tahap 1

| Metrik Penilaian | Nilai Statistik |
| :--- | :---: |
| **Total Siswa Wajib Remedial (Dari Praktikum 1 Web)** | 7 Siswa |
| **Jumlah Siswa Mengumpulkan Jawaban** | 6 Siswa (85.7%) |
| **Jumlah Siswa Belum Mengumpulkan** | 1 Siswa (14.3%) |
| **Jumlah Siswa Tuntas KKM (&ge; 75)** | 0 Siswa (0.0%) |
| **Jumlah Siswa Wajib Remedial Susulan (&lt; 75 / Belum Kumpul)** | 7 Siswa (100.0%) |
| **Nilai Tertinggi** | 58 (Fida Fatah kabalhu) |
| **Nilai Terendah (Peserta Mengumpulkan)** | 27 (aldiansyah & Siti Aminah) |
| **Rata-Rata Nilai Peserta Mengumpulkan** | 42.0 / 100 |

---

## 3. Tabel Rekapitulasi Nilai Remedial Web Kelas XII (Soal ID 13)

| No | NIS | Nama Siswa | DB & Model (20) | Rute & Tampil (30) | Tambah & Validasi (30) | Hapus & Git (20) | Total Nilai | Status KKM | Tautan Repositori GitHub |
| :-: | :---: | :--- | :-: | :-: | :-: | :-: | :-: | :-: | :--- |
| 1 | 242507009 | **Fida Fatah kabalhu** | 15 | 14 | 12 | 17 | **58** | ⚠️ **REMEDIAL SUSULAN** | [GitHub Repo](https://github.com/PennNotfound/REMEDIAL_LARAVEL_242507009_FIDA.git) |
| 2 | 3080277728 | **Ryanza Aulia Pratama** | 16 | 10 | 20 | 9 | **55** | ⚠️ **REMEDIAL SUSULAN** | [GitHub Repo](https://github.com/xder414/REMEDIAL_LARAVEL_3080277728_Ryanza-aulia-pratama.git) |
| 3 | 3093595948 | **ARYA PANCA NAGARA** | 15 | 10 | 8 | 12 | **45** | ⚠️ **REMEDIAL SUSULAN** | [GitHub Repo](https://github.com/aryapancanagara05/PRAKTIKUM1_LARAVEL_3093595948_ARYA.git) |
| 4 | 0081980338 | **Muhamad Rafael** | 16 | 12 | 7 | 5 | **40** | ⚠️ **REMEDIAL SUSULAN** | [GitHub Repo](https://github.com/rafaelzv770/REMEDIAL_LARAVEL_0081980338_MUHAMAD_RAFAEL.git) |
| 5 | 0096879959 | **aldiansyah** | 5 | 8 | 6 | 8 | **27** | ⚠️ **REMEDIAL SUSULAN** | [GitHub Repo](https://github.com/aldiansyah-12/PRAKTIKUM1_LARAVEL_0096879959_aldiansyah.git) |
| 6 | 0085361615 | **Siti Aminah** | 12 | 5 | 5 | 5 | **27** | ⚠️ **REMEDIAL SUSULAN** | [GitHub Repo](https://github.com/tyaaaaaaaaaaa/remed2.git) |
| 7 | 00094478877 | **Tita** | 0 | 0 | 0 | 0 | **0** | ❌ **BELUM KUMPUL** | - |

---

## 4. Analisis Detail & Catatan Evaluasi Per Siswa

### 1. Fida Fatah kabalhu (NIS: 242507009) — Nilai: 58 (Remedial Susulan)
- **Kekuatan:**
  - Disiplin Git paling baik di sesi remedial: 4 commit bertahap (11:10–13:33 WIB) dengan pesan commit yang jelas.
  - Seluruh rute (`/kunjungan`, `/kunjungan/tambah`, `/kunjungan/simpan`, `/kunjungan/hapus/{id}`) dan method controller (`index`, `tambah`, `simpan`, `hapus`) sudah dibuat.
- **Temuan Teknis / Kekurangan:**
  - Salah ketik `'no_telpon'` (seharusnya `'no_telepon'`) pada `$fillable` di `app/Models/Kunjungan.php` dan aturan validasi `simpan()` di `KunjunganController.php`.
  - Validasi `simpan()` mewajibkan `'status' => 'required'`, padahal form `tambah.blade.php` tidak memiliki input `status` (seharusnya diisi otomatis `'Menunggu'`).
  - Pada `resources/views/index.blade.php`, `@foreach ($kunjungan as $k)` masih membungkus 4 baris statis (*Rina Safitri*, dst.) dengan action `/kunjungan/hapus/1`; kartu ringkasan (`0 Pasien`) dan `.alert-success` juga belum dinamis.
  - Blok `.alert-error` di `tambah.blade.php` belum dibungkus `@if ($errors->any())`.
- **Umpan Balik Guru Terpublikasi:**
  > *"Belum tuntas KKM (58/75). Disiplin Git baik (4 commit bertahap), rute dan method controller sudah dibuat. Perbaikan untuk remedial susulan: (1) perbaiki typo 'no_telpon' menjadi 'no_telepon' pada Model Kunjungan dan validasi simpan(), (2) hapus aturan 'status' => 'required' karena tidak ada input status di form (set default 'Menunggu'), (3) tampilkan data dinamis di @foreach index.blade.php dan kartu ringkasan (bukan baris statis), serta (4) tampilkan @if ($errors->any()) dan flash message session('success')."*

### 2. Ryanza Aulia Pratama (NIS: 3080277728) — Nilai: 55 (Remedial Susulan)
- **Kekuatan:**
  - Implementasi `store()` dan `destroy()` pada `KunjunganController.php` lengkap dengan validasi, status default `'Menunggu'`, dan flash message.
  - Form `tambah.blade.php` sudah menerapkan `@csrf`, `@if ($errors->any())`, serta `old(...)` untuk menjaga nilai input.
- **Temuan Teknis / Kekurangan:**
  - Ketidaksesuaian total antara `routes/web.php` (memanggil `index`, `tambah`, `simpan`, `hapus`) dan `KunjunganController.php` (mendefinisikan `index1`, `create`, `store`, `destroy`).
  - Penulisan parameter rute hapus salah sintaks: `/kunjungan/hapus/(id)` (menggunakan kurung biasa, seharusnya `{id}`).
  - View `index.blade.php` yang dipanggil `index1()` tidak tersedia; file `index1.blade.php` yang ada tertimpa salinan form `tambah.blade.php`.
  - Nama berkas model huruf kecil (`app/Models/kunjungan.php`) dengan nama kelas `Kunjungan`, dan baru memiliki 1 commit (`first commit` pukul 13:47 WIB).
- **Umpan Balik Guru Terpublikasi:**
  > *"Belum tuntas KKM (55/75). Form tambah.blade.php dan logika store()/destroy() di controller sudah lengkap. Perbaikan untuk remedial susulan: (1) samakan nama method di routes/web.php dengan controller (index/tambah/simpan/hapus vs index1/create/store/destroy), (2) perbaiki parameter rute /kunjungan/hapus/(id) menjadi /kunjungan/hapus/{id}, (3) buat view index.blade.php (saat ini belum ada dan index1.blade.php tertimpa form tambah), serta (4) lakukan minimal 3 commit bertahap."*

### 3. ARYA PANCA NAGARA (NIS: 3093595948) — Nilai: 45 (Remedial Susulan)
- **Kekuatan:**
  - Rute dasar dan konfigurasi tabel/primary key pada model `Kunjungan` sudah dibuat.
  - Tercatat 3 commit bertahap sepanjang sesi (10:34–13:28 WIB).
- **Temuan Teknis / Kekurangan:**
  - Typo `'no_telpon'` pada `$fillable` di `app/Models/Kunjungan.php`.
  - Rute hapus pada `routes/web.php` menggunakan `Route::get`, padahal form hapus menggunakan `method="POST"`.
  - `KunjunganController.php` hanya berisi `index()` tanpa query database dan belum memiliki method `tambah()`, `simpan()`, maupun `hapus()`.
  - `index.blade.php` mengalami error sintaks `@foreach ($Kunjungan as ka)` (kurang `$` pada `ka`) serta masih berisi baris data dan kartu ringkasan statis.
  - Seluruh commit tercatat atas identitas Git `PennNotfound <penngacor@gmail.com>` (konfigurasi Git global di PC lab).
- **Umpan Balik Guru Terpublikasi:**
  > *"Belum tuntas KKM (45/75). Rute dan model dasar sudah ada serta 3 commit bertahap tercatat. Perbaikan untuk remedial susulan: (1) perbaiki typo 'no_telpon' menjadi 'no_telepon' di Model, (2) ubah rute hapus dari Route::get menjadi Route::post, (3) lengkapi method index(), tambah(), simpan(), dan hapus() pada KunjunganController, (4) perbaiki sintaks @foreach ($Kunjungan as ka) menjadi ($kunjungan as $k) dengan data dinamis di index.blade.php, serta (5) pastikan git user.name PC sesuai akun sendiri."*

### 4. Muhamad Rafael (NIS: 0081980338) — Nilai: 40 (Remedial Susulan)
- **Kekuatan:**
  - Model `kunjungan.php` telah mendefinisikan `$table`, `$primaryKey`, dan `$fillable` dengan kolom yang tepat.
  - Method `index1()` pada `KunjunganController.php` sudah melakukan query `orderBy('id_kunjungan','desc')`, `count()`, dan `where('status','menunggu')->count()`.
- **Temuan Teknis / Kekurangan:**
  - Method `tambah()`, `simpan()`, dan `hapus()` pada `KunjunganController.php` masih kosong (`return view('tambah')` diletakkan di method `create()` yang tidak dipanggil rute).
  - `index1.blade.php` error sintaks akibat `@foreach ( )` kosong, serta tabel dan kartu ringkasan masih statis.
  - Pada `tambah.blade.php`, direktif `@csrf` diletakkan di luar tag `<form>`.
  - Hanya terdapat 1 commit (`laravel` pukul 13:30 WIB).
- **Umpan Balik Guru Terpublikasi:**
  > *"Belum tuntas KKM (40/75). Query index1() pada controller sudah benar. Perbaikan untuk remedial susulan: (1) pindahkan return view('tambah') ke method tambah() (atau samakan dengan rute), (2) lengkapi isi method simpan() dan hapus() yang masih kosong, (3) perbaiki sintaks @foreach ( ) di index1.blade.php dan tampilkan data dinamis serta kartu ringkasan, (4) pindahkan @csrf di tambah.blade.php ke dalam tag <form>, serta (5) lakukan minimal 3 commit bertahap."*

### 5. aldiansyah (NIS: 0096879959) — Nilai: 27 (Remedial Susulan)
- **Kekuatan:**
  - Sudah memiliki 2 commit di GitHub dan menyalin struktur template Blade dasar.
- **Temuan Teknis / Kekurangan:**
  - `app/Models/Kunjungan.php` masih kosong.
  - `routes/web.php` memiliki trailing whitespace pada nama method `'tambah                      '` dan belum memiliki rute `/kunjungan/simpan` serta `/kunjungan/hapus/{id}`.
  - Controller bernama `KunjunganControllerr` (double `r`) hanya berisi `index()` tanpa pengiriman data.
  - Terdapat error sintaks Blade: `@foreach` tanpa argumen dan tanpa `@endforeach` di `tambah.blade.php`, serta `@endforeach` di luar `</tbody>` pada `index.blade.php`.
- **Umpan Balik Guru Terpublikasi:**
  > *"Belum tuntas KKM (27/75). Perbaikan untuk remedial susulan: (1) isi konfigurasi $table, $primaryKey, dan $fillable pada Model Kunjungan, (2) hapus spasi pada 'tambah                      ' di routes/web.php dan tambahkan rute /kunjungan/simpan serta /kunjungan/hapus/{id}, (3) rapikan nama controller KunjunganControllerr dan lengkapi method index/tambah/simpan/hapus, serta (4) perbaiki error sintaks Blade (@foreach tanpa @endforeach di tambah.blade.php dan @endforeach di luar </tbody> di index.blade.php)."*

### 6. Siti Aminah (NIS: 0085361615) — Nilai: 27 (Remedial Susulan)
- **Kekuatan:**
  - Model `Kunjungan.php` sudah mendefinisikan `$table = 'tb_kunjungan'` dan `$primaryKey = 'id_kunjungan'`.
- **Temuan Teknis / Kekurangan:**
  - Typo `'tanggal_pengunjung'` pada `$fillable` (seharusnya `'tanggal_kunjungan'`).
  - `routes/web.php` mengarah ke method yang tidak tersedia (`daftar_kunjungan`, `hapus_data_kunjungan`, `tambah_kunjungan`, `menyimpan_data`).
  - `KunjunganController.php` hanya berisi `tambah($request)` dengan pemanggilan tidak valid `$request -> validate(['tb_kunjungan']) ([ ]);`.
  - `index.blade.php` error sintaks (`@foreach ( as )`, `@loop->iteration` di luar tabel).
  - Hanya memiliki 1 commit (`first commit` pukul 13:31 WIB).
- **Umpan Balik Guru Terpublikasi:**
  > *"Belum tuntas KKM (27/75). Perbaikan untuk remedial susulan: (1) perbaiki typo 'tanggal_pengunjung' menjadi 'tanggal_kunjungan' pada $fillable Model, (2) samakan seluruh nama rute dan method antara routes/web.php dan KunjunganController, (3) perbaiki sintaks $request->validate([...]) dan tambahkan method index/simpan/hapus, (4) perbaiki error Blade (@foreach ( as ) dan @loop->iteration) di index.blade.php, serta (5) lakukan minimal 3 commit bertahap."*

### 7. Tita (NIS: 00094478877) — Nilai: 0 (Belum Mengumpulkan)
- **Status:** Belum mengirimkan tautan repositori pada sesi Remedial Web Laravel (`soal_id = 13`). Wajib mengikuti sesi **Remedial Susulan**.

---

## 5. Catatan Persiapan Remedial Susulan
1. Katalog paket soal `id = 13` pada [src/config/soal_catalog.php](file:///C:/xampp/htdocs/src/config/soal_catalog.php) dan tabel `soal` telah diselaraskan ke [SOAL_REMEDIAL_WEB_LARAVEL_XII.md](file:///C:/xampp/htdocs/xii/remedial/WEB_LARAVEL/SOAL_REMEDIAL_WEB_LARAVEL_XII.md) dan [database_kunjungan.sql](file:///C:/xampp/htdocs/xii/remedial/WEB_LARAVEL/database_kunjungan.sql).
2. Status `is_active` pada `soal_id = 13` saat ini `0` (nonaktif). Guru dapat mengaktifkan saklar sesi melalui menu **Kontrol Sesi** saat remedial susulan dimulai.
3. Ketika siswa yang sudah pernah mengumpulkan mengirim ulang tautan GitHub ke `soal_id = 13`, sistem Portal Lab memperbarui `waktu_kirim` dan `jawaban_konten` pada baris pengumpulan yang sama (tanpa me-reset `nilai` lama). Guru perlu memeriksa kolom `waktu_kirim` pada halaman **Monitoring Pengumpulan** (`filter_soal=13`) untuk menilai ulang kiriman terbaru saat remedial susulan selesai.
