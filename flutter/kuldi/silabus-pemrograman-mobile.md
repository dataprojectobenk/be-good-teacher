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

Mata kuliah ini mengajarkan cara membuat aplikasi mobile dari nol menggunakan Flutter dan bahasa pemrograman Dart. Materi disusun bertahap dan sederhana dengan pendekatan **Dart dulu, baru Flutter**, agar pemahaman mahasiswa terbangun utuh dari fondasi.

Mahasiswa tidak langsung membuat dan menjalankan project Flutter di pertemuan pertama. Di Pertemuan 1–4 mahasiswa lebih dulu memahami konsep pemrograman mobile, menyiapkan lingkungan pengembangan, dan menguasai dasar bahasa Dart melalui DartPad dan contoh program sederhana. Setelah dasar Dart dikuasai, mahasiswa baru dikenalkan pada Flutter dan membuat project pertama di Pertemuan 5, lalu dilanjutkan dengan membangun tampilan dengan widget, mengolah data sederhana, sampai membuat aplikasi dengan halaman login dan fitur CRUD (Create, Read, Update, Delete).

Urutan materi tetap mengacu pada playlist **Tutorial Flutter Bahasa Indonesia** dari channel **Kuldii Project** di YouTube, yang dipakai sebagai video pendamping di setiap pertemuan. Urutan pemakaian video di kelas disesuaikan dengan pendekatan baru ini: video dan praktik dasar Dart didahulukan, baru kemudian video pengenalan dan pembuatan project Flutter. Mahasiswa menonton video sesuai topik pertemuan, lalu mempraktikkannya langsung di kelas.

Di akhir semester, mahasiswa menghasilkan satu aplikasi mobile sederhana yang menggabungkan login dan CRUD data sebagai proyek akhir.

## Capaian pembelajaran mata kuliah (CPMK)

Setelah mengikuti mata kuliah ini, mahasiswa mampu:

1. Menjelaskan konsep dasar pemrograman mobile dan menyiapkan lingkungan pengembangan (Flutter SDK, Android Studio, Visual Studio Code, dan DartPad).
2. Menulis program dasar dengan bahasa Dart: variabel, tipe data, operator, kondisi, perulangan, function, dan class sederhana.
3. Membuat dan menjalankan project Flutter pertama setelah memahami dasar Dart, serta menjelaskan struktur dasar project dan cara kerja hot reload.
4. Membangun tampilan aplikasi menggunakan widget dasar dan layout Flutter.
5. Membuat aplikasi yang interaktif dengan StatefulWidget dan mengelola perubahan data di layar.
6. Membuat form input dan halaman login sederhana, serta berpindah halaman dengan navigasi dasar.
7. Mengolah data dengan pola CRUD sederhana dan menampilkan data dari REST API menggunakan HTTP request.

## Metode pembelajaran

- Penjelasan singkat oleh dosen di awal pertemuan, difokuskan pada konsep inti saja.
- Fondasi Dart lebih dulu di Pertemuan 1–4: praktik Dart dikerjakan di DartPad agar mahasiswa fokus pada logika dan sintaks, tanpa terbebani pembuatan project Flutter.
- Setelah dasar Dart dikuasai, praktik Flutter dimulai di Pertemuan 5 dengan pembuatan project pertama.
- Menonton video playlist acuan sesuai topik pertemuan sebagai bahan belajar mandiri, dengan urutan yang disesuaikan pada pendekatan Dart dulu, baru Flutter.
- Praktik langsung (live coding) mengikuti contoh pada video, dikerjakan langkah demi langkah.
- Tugas praktik singkat di akhir topik untuk memastikan mahasiswa bisa mengulang contoh tanpa melihat video.

## Rincian pertemuan

Alur pertemuan dibagi menjadi tiga tahap. Tahap fondasi (Pertemuan 1–4) membangun pemahaman Dart dari nol. Tahap pengenalan Flutter (Pertemuan 5–7) memakai fondasi itu untuk membuat dan menampilkan aplikasi pertama. Tahap pengembangan (Pertemuan 9–14) menambahkan interaktivitas, login, navigasi, CRUD, dan REST API, dengan UTS praktik di Pertemuan 8 sebagai titik tengah.

| Pertemuan | Topik | Pokok bahasan | Praktik / tugas |
| ---: | --- | --- | --- |
| 1 | Pengenalan pemrograman mobile dan Dart pertama | Apa itu pemrograman mobile, gambaran aplikasi native dan cross-platform, peran Flutter dan Dart, instalasi Flutter SDK, Android Studio, dan VS Code, mengenal DartPad, struktur program Dart (`main` dan `print`) | Program Dart pertama di DartPad menampilkan biodata sederhana |
| 2 | Dasar Dart: variabel dan tipe data | Variabel, tipe data (String, int, double, bool), `var`, `final`, `const`, operator dasar | Program Dart sederhana menampilkan data mahasiswa di DartPad |
| 3 | Dasar Dart: kondisi dan perulangan | if-else, switch, for, while, function sederhana | Program nilai: menentukan lulus atau tidak lulus di DartPad |
| 4 | Dasar Dart: class dan objek | Class, objek, constructor, List dan Map sederhana | Membuat class dan List data barang di DartPad |
| 5 | Pengenalan Flutter dan project pertama | Apa itu Flutter, widget sebagai pembangun tampilan, membuat project pertama, struktur folder project dan `main.dart`, menjalankan aplikasi di emulator atau HP, hot reload | Project Flutter pertama berhasil dijalankan, teks tampilan diubah dengan hot reload |
| 6 | Widget dasar dan layout | MaterialApp, Scaffold, AppBar, Text, Icon, Container, Row, Column, SizedBox, Padding, Center | Aplikasi satu halaman profil sederhana dengan judul, teks, dan ikon |
| 7 | Menampilkan daftar data | Image, ListView, ListTile, menampilkan List data ke layar | Aplikasi daftar barang atau daftar kontak |
| 8 | Ujian Tengah Semester (UTS) | Praktik: program Dart sederhana dan aplikasi daftar data sederhana dari materi pertemuan 1–7 | Ujian praktik di laboratorium |
| 9 | StatefulWidget dan setState | Perbedaan Stateless dan Stateful, setState, perubahan data di layar | Aplikasi counter dan ubah teks/tampilan |
| 10 | Form input dan login | TextField, ElevatedButton, membaca input pengguna, halaman login sederhana | Halaman login dengan cek username dan password sederhana |
| 11 | Navigasi antar halaman | Navigator push dan pop, berpindah halaman, mengirim data sederhana antar halaman | Aplikasi dua halaman: login lalu ke halaman utama |
| 12 | CRUD data sederhana | Model data, tambah data (Create), tampil data (Read), ubah data (Update), hapus data (Delete) pada List | Aplikasi CRUD data barang atau data mahasiswa |
| 13 | HTTP request dan REST API | Pengenalan REST API, HTTP GET untuk mengambil dan menampilkan data, HTTP POST untuk mengirim data | Menampilkan data dari API publik ke ListView |
| 14 | Proyek akhir | Menggabungkan login, navigasi, dan CRUD dalam satu aplikasi, presentasi dan demo aplikasi | Presentasi proyek akhir kelompok/individu |

Catatan untuk Pertemuan 4: blok dasar Dart ditutup di pertemuan ini. Kuis 1 Dasar Dart dilaksanakan di akhir Pertemuan 4 untuk menguji pemahaman Pertemuan 1–4, sebelum mahasiswa masuk ke Flutter di Pertemuan 5.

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

- Playlist **Tutorial Flutter Bahasa Indonesia** — Kuldii Project (YouTube), dipakai sebagai pendamping di setiap pertemuan, dengan urutan pemakaian di kelas disesuaikan pada pendekatan Dart dulu, baru Flutter.
- Video pembuka seri, dipakai sebagai pendamping pengenalan Flutter di Pertemuan 5: [FLUTTER 01 Pengenalan Flutter (Tutorial Flutter Bahasa Indonesia)](https://www.youtube.com/watch?v=epRWFH47xCI)
- Video materi pertemuan 13: [FLUTTER 40 HTTP Request / Rest API (Tutorial Flutter Bahasa Indonesia)](https://www.youtube.com/watch?v=saSPGkvgg_M)

Referensi pendukung:

- Dokumentasi resmi Flutter dan bahasa Dart, dipakai saat mahasiswa menemui error atau ingin melihat contoh properti widget.
- DartPad, dipakai untuk praktik dasar Dart di Pertemuan 1–4.
- Bahan ajar dan contoh kode yang dibagikan dosen di setiap pertemuan.
