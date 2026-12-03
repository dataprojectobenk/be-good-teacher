# Bahan Ajar Pertemuan 1 — Pengenalan Pemrograman Mobile dan Dart Pertama

## Identitas pertemuan

| Komponen | Keterangan |
| --- | --- |
| Mata kuliah | Pemrograman Mobile |
| Bobot | 4 SKS |
| Pertemuan | 1 dari 14 pertemuan |
| Topik | Pengenalan pemrograman mobile, instalasi alat, dan program Dart pertama |
| Pertemuan sebelumnya | — |
| Praktik | Program Dart pertama di DartPad menampilkan teks dan variabel sederhana |

## Tujuan pembelajaran

Setelah mengikuti pertemuan ini, mahasiswa mampu:

1. Menjelaskan apa itu pemrograman mobile dengan bahasa sendiri.
2. Menjelaskan perbedaan sederhana aplikasi Android dan iOS.
3. Menjelaskan apa itu Flutter dan apa peran bahasa Dart di dalamnya.
4. Menyiapkan Flutter SDK, Android Studio, dan Visual Studio Code.
5. Membuka dan menggunakan DartPad di browser.
6. Menulis program Dart pertama dengan `void main()` dan `print()`.
7. Membuat variabel sederhana dan menampilkannya dengan `print()`.

## Cara menggunakan bahan ajar ini

Baca materi dari atas ke bawah, lalu ikuti setiap langkah praktiknya secara berurutan. Pada pertemuan ini ada dua jenis praktik:

- Menyiapkan alat: menginstal Flutter SDK, Android Studio, dan Visual Studio Code, lengkap dengan plugin dan *extension* Dart serta Flutter.
- Menulis program pertama: menulis kode Dart di **DartPad**, tanpa membuat project Flutter.

Pertemuan ini sengaja **belum** membuat dan menjalankan project Flutter. Alasannya sederhana: isi project Flutter ditulis dengan bahasa Dart. Jika Dart belum dikenal, kode di dalam project hanya akan disalin tanpa dipahami.

Urutan belajar pada mata kuliah ini adalah **Dart dulu, baru Flutter**:

- Pertemuan 1–4: dasar bahasa Dart.
- Pertemuan 5: project Flutter pertama dibuat dan dijalankan, setelah dasar Dart selesai.

Belum ada materi login, CRUD, widget, atau logika yang rumit pada pertemuan ini.

---

## 1. Apa itu pemrograman mobile?

Pemrograman mobile adalah kegiatan membuat aplikasi yang berjalan di perangkat bergerak, terutama HP dan tablet.

Contoh aplikasi mobile yang dipakai sehari-hari:

- Aplikasi pesan, contohnya WhatsApp.
- Aplikasi belanja dan pembayaran.
- Aplikasi kampus, perbankan, dan transportasi.

Aplikasi mobile berbeda dengan aplikasi desktop. Layarnya lebih kecil, penggunanya memakai sentuhan, dan aplikasi harus tetap ringan supaya nyaman dipakai di HP.

### Android dan iOS

Dua sistem operasi mobile yang paling banyak dipakai adalah:

| Sistem operasi | Penjelasan sederhana |
| --- | --- |
| Android | Dipakai di banyak merek HP, dikembangkan oleh Google |
| iOS | Dipakai khusus di iPhone, dikembangkan oleh Apple |

Dulu, aplikasi Android dan iOS biasanya dibuat terpisah dengan bahasa yang berbeda. Cara itu memakan waktu karena pekerjaan yang sama dilakukan dua kali.

Sekarang ada cara yang lebih sederhana: menulis kode **satu kali**, lalu hasilnya bisa dijalankan di Android dan iOS. Cara ini disebut *satu codebase, banyak platform*, dan inilah cara kerja Flutter yang dipakai pada mata kuliah ini.

## 2. Mengenal Flutter dan Dart

Flutter adalah alat dari Google untuk membuat aplikasi mobile dari satu *codebase*.

Flutter bisa dipahami dengan dua cara sederhana:

- **Sebagai SDK** (*Software Development Kit*), yaitu kumpulan alat yang dipakai untuk membuat, menjalankan, dan meng-*compile* kode menjadi aplikasi.
- **Sebagai *framework***, yaitu kerangka kerja yang sudah menyediakan banyak komponen siap pakai, sehingga kita tidak perlu membuat semuanya dari nol.

Komponen siap pakai di Flutter disebut *widget*, contohnya teks, tombol, dan kolom isian. Widget baru dipelajari mulai Pertemuan 5, setelah dasar Dart selesai. Pada pertemuan ini, cukup kenal namanya dulu.

### Peran bahasa Dart

Flutter hanya menggunakan satu bahasa pemrograman, yaitu **Dart**.

Dart juga dikembangkan oleh Google. Dart adalah bahasa berbasis pemrograman berorientasi objek (*object-oriented programming* / OOP), dan cara menulisnya terasa mirip JavaScript dan Java.

Pembagian perannya sederhana:

| Bagian | Perannya |
| --- | --- |
| Dart | Bahasa untuk menulis logika dan tampilan aplikasi |
| Flutter | *Framework* yang menyediakan alat dan komponennya |

Karena semua kode Flutter ditulis dengan Dart, memahami Dart adalah langkah pertama. Tanpa dasar Dart, baris-baris kode Flutter seperti `void main()`, variabel, dan *class* akan terlihat asing.

Dasar bahasa Dart dipelajari bertahap pada empat pertemuan pertama:

- Pertemuan 1: program Dart pertama, `print()` dan variabel sederhana.
- Pertemuan 2: variabel dan tipe data secara lengkap.
- Pertemuan 3: kondisi dan perulangan.
- Pertemuan 4: *class* dan objek.

Setelah itu, pada Pertemuan 5, barulah project Flutter pertama dibuat dan dijalankan. Pada saat itu, kode di dalam project sudah bisa dibaca dan dipahami, bukan sekadar disalin.

## 3. Alat yang disiapkan

Untuk pemula, hanya ada tiga alat utama yang perlu disiapkan. Ikuti panduan resmi di dokumentasi Flutter, lalu sesuaikan dengan sistem operasi yang dipakai, Windows atau macOS.

| Alat | Fungsi untuk pemula |
| --- | --- |
| Flutter SDK | Alat inti untuk membuat, menjalankan, dan meng-*compile* project Flutter |
| Android Studio | Menyediakan Android *emulator* dan perangkat pendukung untuk menjalankan aplikasi Android |
| Visual Studio Code | *Text editor* ringan untuk menulis kode |

Tempat mengunduhnya:

- Flutter SDK: dari dokumentasi resmi Flutter di flutter.dev.
- Android Studio: dari developer.android.com/studio.
- Visual Studio Code: dari code.visualstudio.com/download.

Khusus pengguna macOS, untuk kebutuhan iOS juga dikenalkan Xcode. Pengguna Windows cukup fokus pada Android terlebih dahulu.

Alat-alat ini disiapkan sejak Pertemuan 1 supaya tidak mengganggu praktik pada pertemuan berikutnya. Namun, untuk praktik Dart pada Pertemuan 1–4, alat utama yang benar-benar dipakai adalah **DartPad** di browser. Flutter SDK, Android Studio, dan Visual Studio Code akan dipakai penuh mulai Pertemuan 5 saat project Flutter pertama dibuat.

## 4. Langkah instalasi

Lakukan langkah berikut secara berurutan:

1. Buka dokumentasi Flutter, pilih sistem operasi yang dipakai, lalu unduh dan pasang Flutter SDK.
2. Instal Android Studio.
3. Instal Visual Studio Code.
4. Di Android Studio, instal plugin **Dart** dan **Flutter**.
5. Di Visual Studio Code, instal *extension* **Dart** dan **Flutter** juga.

Kesalahan yang paling sering terjadi: *extension* Flutter di Visual Studio Code belum terpasang. Jika itu terjadi, kembali ke langkah 5, instal *extension*-nya, lalu tutup dan buka kembali Visual Studio Code.

Hasil instalasi pada pertemuan ini cukup dibuktikan dengan tiga alat di atas sudah terpasang dan plugin serta *extension* Dart dan Flutter sudah aktif. Belum perlu membuat project apa pun.

### Periksa pemahaman sebelum praktik

Jawab singkat, satu sampai dua kalimat untuk tiap pertanyaan:

1. Apa perbedaan peran Flutter SDK dan Visual Studio Code?
2. Mengapa plugin dan *extension* Dart serta Flutter perlu dipasang di Android Studio dan di Visual Studio Code?
3. Mengapa pada mata kuliah ini bahasa Dart dipelajari dulu sebelum membuat project Flutter?

## 5. Mengenal DartPad

DartPad adalah tempat mencoba kode Dart langsung di browser, tanpa instal aplikasi tambahan.

Cara membukanya:

1. Buka browser, lalu kunjungi **dartpad.dev**.
2. Hapus isi editor jika masih ada contoh kode bawaan.
3. Tulis atau salin kode Dart ke editor.
4. Tekan tombol **Run**.
5. Lihat hasilnya pada bagian keluaran (*output*) di sebelah kanan.

Bagian-bagian DartPad yang perlu dikenal hanya tiga:

| Bagian | Fungsinya |
| --- | --- |
| Editor | Tempat menulis kode Dart |
| Tombol *Run* | Menjalankan kode yang sudah ditulis |
| Keluaran (*output*) | Tempat hasil program ditampilkan |

DartPad dipakai pada Pertemuan 1–4 untuk semua praktik dasar Dart. Dengan DartPad, mahasiswa bisa fokus pada bahasanya dulu, tanpa terganggu urusan membuat project, memilih *emulator*, atau menjalankan aplikasi.

## 6. Program Dart pertama: print()

Setiap program Dart selalu dimulai dari bagian ini:

```dart
void main() {
  // perintah ditulis di dalam tanda kurung kurawal ini
}
```

Baris `void main() { ... }` adalah bagian yang pertama dijalankan Dart. Semua perintah pada pertemuan ini ditulis di dalamnya.

Untuk menampilkan teks ke layar, gunakan fungsi `print()`:

```dart
void main() {
  print('Halo, Dart!');
}
```

Hasilnya:

```text
Halo, Dart!
```

Hal sederhana yang perlu diperhatikan:

- Teks ditulis di dalam tanda kutip satu `'...'`.
- Perintah `print(...)` diakhiri tanda titik koma `;`.
- Tanda kurung kurawal buka `{` dan tutup `}` harus berpasangan.

Coba tampilkan lebih dari satu baris:

```dart
void main() {
  print('Selamat datang di Pemrograman Mobile');
  print('Hari ini kita belajar Dart');
}
```

Hasilnya:

```text
Selamat datang di Pemrograman Mobile
Hari ini kita belajar Dart
```

Setiap `print()` menampilkan satu baris baru. Inilah cara paling sederhana untuk melihat hasil program, dan cara ini dipakai terus pada Pertemuan 2 sampai 4.

## 7. Variabel sederhana

Variabel adalah tempat untuk menyimpan data di dalam program.

Bayangkan variabel seperti kotak yang diberi nama. Kotak itu berisi satu nilai, dan kita bisa memanggil nilainya dengan menyebut nama kotaknya.

Contoh paling sederhana:

```dart
void main() {
  String nama = 'Budi';
  int umur = 20;

  print(nama);
  print(umur);
}
```

Hasilnya:

```text
Budi
20
```

Penjelasan singkat:

| Bagian | Artinya |
| --- | --- |
| `String` | Tipe data untuk teks |
| `int` | Tipe data untuk bilangan bulat |
| `nama` dan `umur` | Nama variabel |
| `'Budi'` dan `20` | Nilai yang disimpan |
| `=` | Memasukkan nilai ke variabel |

Variabel juga bisa ditampilkan di dalam teks dengan tanda `$` diikuti nama variabel:

```dart
void main() {
  String nama = 'Budi';
  int umur = 20;

  print('Nama saya $nama');
  print('Umur saya $umur tahun');
}
```

Hasilnya:

```text
Nama saya Budi
Umur saya 20 tahun
```

Pada pertemuan ini variabel cukup dikenalkan sampai di sini. Penjelasan lengkap tentang variabel, tipe data `String`, `int`, `double`, dan `bool`, serta `var`, `final`, dan `const` dipelajari pada Pertemuan 2.

## 8. Contoh program lengkap: perkenalan diri

Program berikut menggabungkan semua materi pertemuan ini: `void main()`, `print()`, dan variabel sederhana.

Salin seluruh kode ini ke DartPad, lalu jalankan.

```dart
void main() {
  // Variabel sederhana untuk data diri
  String nama = 'Budi Santoso';
  String nim = '2201010001';
  String jurusan = 'Informatika';
  int semester = 5;

  // Menampilkan data dengan print
  print('=== Perkenalan Diri ===');
  print('Halo, Dart!');
  print('Nama     : $nama');
  print('NIM      : $nim');
  print('Jurusan  : $jurusan');
  print('Semester : $semester');
}
```

### Hasil yang ditampilkan

```text
=== Perkenalan Diri ===
Halo, Dart!
Nama     : Budi Santoso
NIM      : 2201010001
Jurusan  : Informatika
Semester : 5
```

### Penjelasan singkat program

- Semua perintah ditulis di dalam `void main() { ... }`. Bagian inilah yang pertama dijalankan Dart.
- `nama`, `nim`, dan `jurusan` adalah variabel bertipe `String` karena isinya teks. NIM ditulis sebagai teks karena NIM tidak pernah dihitung, hanya dibaca.
- `semester` adalah variabel bertipe `int` karena isinya bilangan bulat.
- Setiap baris `print()` menampilkan satu baris data. Tanda `$` menyisipkan nilai variabel ke dalam teks.

Coba ubah nilai `nama` menjadi namamu sendiri, lalu jalankan lagi. Perhatikan baris `Nama` pada hasil tampilannya ikut berubah, tanpa perlu mengubah baris `print()`-nya.

## Ringkasan

- Pemrograman mobile adalah kegiatan membuat aplikasi untuk HP dan tablet, terutama untuk Android dan iOS.
- Flutter adalah SDK dan *framework* dari Google untuk membuat aplikasi Android, iOS, dan web dari satu *codebase*.
- Dart adalah satu-satunya bahasa yang dipakai di Flutter, dipakai untuk menulis logika dan tampilan aplikasi. Karena itu, Dart dipelajari dulu pada Pertemuan 1–4, dan project Flutter pertama baru dibuat pada Pertemuan 5.
- Alat utama untuk pemula ada tiga: Flutter SDK sebagai alat inti, Android Studio untuk *emulator* Android, dan Visual Studio Code untuk menulis kode.
- Plugin dan *extension* Dart serta Flutter dipasang di Android Studio dan di Visual Studio Code.
- DartPad di browser dipakai untuk mencoba kode Dart tanpa membuat project. Program Dart selalu dimulai dari `void main()`, dan `print()` dipakai untuk menampilkan teks dan nilai variabel ke layar.
- Variabel adalah tempat menyimpan data. Pada pertemuan ini baru dikenalkan variabel sederhana bertipe `String` untuk teks dan `int` untuk bilangan bulat.

## Latihan mandiri

Kerjakan sendiri mengikuti langkah pada bahan ajar ini. Latihan ini membutuhkan waktu sekitar 30–45 menit.

1. Siapkan Flutter SDK, Android Studio, dan Visual Studio Code, lengkap dengan plugin dan *extension* Dart serta Flutter, lalu buat daftar centang sederhana untuk membuktikan ketiganya sudah terpasang.
2. Buka DartPad, tulis program dengan `void main()` yang menampilkan tiga baris teks dengan `print()`: nama mata kuliah, nama kampus, dan kalimat `Halo, Dart!`.
3. Buat program perkenalan diri seperti contoh pada Bagian 8, tetapi isinya data kamu sendiri: nama, NIM, jurusan, dan semester. Gunakan variabel `String` dan `int`.
4. Ubah satu nilai variabel saja, misalnya `semester`, jalankan lagi, dan tulis dalam 1–2 kalimat apa yang berubah pada hasil tampilannya.
5. Ambil tangkapan layar hasil program perkenalan diri di DartPad sebagai bukti praktik, lalu simpan bersama kode programnya.

Simpan hasil latihanmu. Cara menulis program Dart di DartPad ini akan dipakai lagi pada Pertemuan 2 saat belajar variabel dan tipe data secara lengkap.

## Referensi pendamping

- Silabus Pemrograman Mobile — Pertemuan 1: Pengenalan pemrograman mobile, apa itu Flutter dan Dart, instalasi Flutter SDK, Android Studio, dan VS Code, serta program Dart pertama di DartPad dengan `print()` dan variabel sederhana, dengan praktik program Dart pertama di DartPad. Project Flutter pertama dilaksanakan pada Pertemuan 5.
- Playlist **Tutorial Flutter Bahasa Indonesia** — Kuldii Project (YouTube), video pembuka seri: FLUTTER 01 Introduction to Flutter, sesuai urutan pertemuan.
- Dokumentasi resmi Flutter, Android Studio, dan Visual Studio Code, dipakai untuk langkah instalasi sesuai sistem operasi yang digunakan.
- DartPad (dartpad.dev), dipakai untuk menulis dan menjalankan program Dart pertama di browser.
