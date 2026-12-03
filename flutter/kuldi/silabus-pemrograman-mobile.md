# Silabus Mata Kuliah Pemrograman Mobile

## Identitas mata kuliah

| Komponen | Keterangan |
| --- | --- |
| Nama mata kuliah | Pemrograman Mobile |
| Program studi | — |
| Semester | — |
| Bobot | 4 SKS |
| Sifat | Teori dan praktik |
| Dosen pengampu | — |
| Prasyarat | Dasar Pemrograman |

## Deskripsi mata kuliah

Mata kuliah ini mengajarkan cara membuat aplikasi mobile dari nol menggunakan Flutter dan bahasa pemrograman Dart. Materi disusun bertahap dan sederhana: mahasiswa mulai dari pengenalan dan instalasi, mengenal dasar bahasa Dart, membangun tampilan dengan widget, mengolah data sederhana, sampai membuat aplikasi dengan halaman login dan fitur CRUD (Create, Read, Update, Delete).

Urutan materi mengikuti playlist **Tutorial Flutter Bahasa Indonesia** dari channel **Kuldii Project** di YouTube, yang dipakai sebagai video pendamping di setiap pertemuan. Mahasiswa menonton video sesuai topik pertemuan, lalu mempraktikkannya langsung di kelas.

Di akhir semester, mahasiswa menghasilkan satu aplikasi mobile sederhana yang menggabungkan login dan CRUD data sebagai proyek akhir.

## Capaian pembelajaran mata kuliah (CPMK)

Setelah mengikuti mata kuliah ini, mahasiswa mampu:

1. Menginstal Flutter dan menyiapkan lingkungan pengembangan (Android Studio dan Visual Studio Code) sampai aplikasi pertama berhasil dijalankan.
2. Menulis program dasar dengan bahasa Dart: variabel, tipe data, operator, kondisi, perulangan, function, dan class sederhana.
3. Membangun tampilan aplikasi menggunakan widget dasar dan layout Flutter.
4. Membuat aplikasi yang interaktif dengan StatefulWidget dan mengelola perubahan data di layar.
5. Membuat form input dan halaman login sederhana, serta berpindah halaman dengan navigasi dasar.
6. Mengolah data dengan pola CRUD sederhana dan menampilkan data dari REST API menggunakan HTTP request.

## Metode pembelajaran

- Penjelasan singkat oleh dosen di awal pertemuan, difokuskan pada konsep inti saja.
- Menonton video playlist acuan sesuai topik pertemuan sebagai bahan belajar mandiri.
- Praktik langsung (live coding) mengikuti contoh pada video, dikerjakan langkah demi langkah.
- Tugas praktik singkat di akhir topik untuk memastikan mahasiswa bisa mengulang contoh tanpa melihat video.

## Rincian pertemuan

| Pertemuan | Topik | Pokok bahasan | Praktik / tugas |
| ---: | --- | --- | --- |
| 1 | Pengenalan Flutter | Apa itu Flutter dan Dart, instalasi Flutter, Android Studio, dan VS Code, membuat dan menjalankan project pertama, hot reload | Project pertama berhasil dijalankan di emulator atau HP |
| 2 | Dasar Dart: variabel dan tipe data | Variabel, tipe data (String, int, double, bool), operator dasar | Program Dart sederhana menampilkan data mahasiswa |
| 3 | Dasar Dart: kondisi dan perulangan | if-else, switch, for, while, function sederhana | Program nilai: menentukan lulus atau tidak lulus |
| 4 | Dasar Dart: class dan objek | Class, objek, constructor, List dan Map sederhana | Membuat class dan List data barang |
| 5 | Struktur aplikasi dan widget dasar | MaterialApp, Scaffold, AppBar, Text, Icon, struktur folder project | Aplikasi satu halaman dengan judul dan teks |
| 6 | Layout dasar | Container, Row, Column, SizedBox, Padding, Center | Meniru tampilan profil sederhana |
| 7 | Menampilkan daftar data | Image, ListView, ListTile, menampilkan List data ke layar | Aplikasi daftar barang atau daftar kontak |
| 8 | Ujian Tengah Semester (UTS) | Praktik: aplikasi daftar data sederhana dari materi pertemuan 1–7 | Ujian praktik di laboratorium |
| 9 | StatefulWidget dan setState | Perbedaan Stateless dan Stateful, setState, perubahan data di layar | Aplikasi counter dan ubah teks/tampilan |
| 10 | Form input dan login | TextField, ElevatedButton, membaca input pengguna, halaman login sederhana | Halaman login dengan cek username dan password sederhana |
| 11 | Navigasi antar halaman | Navigator push dan pop, berpindah halaman, mengirim data sederhana antar halaman | Aplikasi dua halaman: login lalu ke halaman utama |
| 12 | CRUD data sederhana | Model data, tambah data (Create), tampil data (Read), ubah data (Update), hapus data (Delete) pada List | Aplikasi CRUD data barang atau data mahasiswa |
| 13 | HTTP request dan REST API | Pengenalan REST API, HTTP GET untuk mengambil dan menampilkan data, HTTP POST untuk mengirim data | Menampilkan data dari API publik ke ListView |
| 14 | Proyek akhir | Menggabungkan login, navigasi, dan CRUD dalam satu aplikasi, presentasi dan demo aplikasi | Presentasi proyek akhir kelompok/individu |

Catatan untuk pertemuan 13: materi mengikuti video FLUTTER 40 (HTTP Request / Rest API) dan FLUTTER 41 (HTTP Request Post Method) pada playlist acuan.

## Penilaian

| Komponen | Bobot |
| --- | ---: |
| Kehadiran dan keaktifan | 10% |
| Tugas dan praktik mingguan | 30% |
| Ujian Tengah Semester (praktik) | 25% |
| Proyek akhir (aplikasi login + CRUD) | 35% |

Bobot penilaian dapat disesuaikan dengan ketentuan program studi masing-masing.

## Referensi

Referensi utama mata kuliah ini adalah seri video berikut:

- Playlist **Tutorial Flutter Bahasa Indonesia** — Kuldii Project (YouTube), diikuti sesuai urutan nomor video di setiap pertemuan.
- Video pembuka seri: [FLUTTER 01 Pengenalan Flutter (Tutorial Flutter Bahasa Indonesia)](https://www.youtube.com/watch?v=epRWFH47xCI)
- Video materi pertemuan 13: [FLUTTER 40 HTTP Request / Rest API (Tutorial Flutter Bahasa Indonesia)](https://www.youtube.com/watch?v=saSPGkvgg_M)

Referensi pendukung:

- Dokumentasi resmi Flutter dan bahasa Dart, dipakai saat mahasiswa menemui error atau ingin melihat contoh properti widget.
- Bahan ajar dan contoh kode yang dibagikan dosen di setiap pertemuan.
