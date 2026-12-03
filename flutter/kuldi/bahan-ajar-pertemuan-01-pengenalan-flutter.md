# Bahan Ajar Pertemuan 1 — Pengenalan Flutter

## Identitas pertemuan

| Komponen | Keterangan |
| --- | --- |
| Mata kuliah | Pemrograman Mobile |
| Bobot | 4 SKS |
| Pertemuan | 1 dari 14 pertemuan |
| Topik | Pengenalan Flutter |
| Pertemuan sebelumnya | — |
| Praktik | Project pertama berhasil dijalankan di emulator atau HP |

## Tujuan pembelajaran

Setelah mengikuti pertemuan ini, mahasiswa mampu:

1. Menjelaskan apa itu Flutter dengan bahasa sendiri.
2. Menjelaskan peran bahasa Dart di dalam Flutter.
3. Menyiapkan Flutter SDK, Android Studio, dan Visual Studio Code.
4. Membuat project Flutter baru dari Visual Studio Code.
5. Menjalankan aplikasi pertama di emulator atau HP.
6. Mencoba fitur *hot reload* dengan mengubah teks pada aplikasi.

## Cara menggunakan bahan ajar ini

Baca materi dari atas ke bawah, lalu ikuti setiap langkah praktiknya secara berurutan. Pada pertemuan ini ada dua jenis praktik:

- Menyiapkan alat: menginstal Flutter SDK, Android Studio, dan Visual Studio Code, lengkap dengan plugin dan *extension* Dart serta Flutter.
- Membuat dan menjalankan project: membuat project pertama dari Visual Studio Code, menjalankannya di emulator atau HP, lalu mencoba *hot reload*.

Belum ada materi login, CRUD, atau logika yang rumit pada pertemuan ini. Tujuannya hanya satu: semua mahasiswa bisa membuat dan menjalankan project pertamanya dengan benar, sebelum masuk ke dasar bahasa Dart pada Pertemuan 2.

---

## 1. Apa itu Flutter?

Flutter adalah alat dari Google untuk membuat aplikasi mobile.

Dengan Flutter, kode ditulis satu kali, lalu aplikasi itu bisa dijalankan di banyak platform. Cara ini disebut *satu codebase, banyak platform*.

| Hal | Penjelasan |
| --- | --- |
| Satu *codebase* | Tidak perlu menulis aplikasi Android dan iOS secara terpisah dari awal |
| Banyak platform | Hasilnya bisa dijalankan di Android, iOS, dan web |
| Dibuat oleh | Google |

Flutter bisa dipahami dengan dua cara sederhana:

- **Sebagai SDK** (*Software Development Kit*), yaitu kumpulan alat yang dipakai untuk membuat, menjalankan, dan meng-*compile* kode menjadi aplikasi.
- **Sebagai *framework***, yaitu kerangka kerja yang sudah menyediakan banyak komponen siap pakai, sehingga kita tidak perlu membuat semuanya dari nol.

Komponen siap pakai di Flutter disebut *widget*, contohnya teks, tombol, dan kolom isian. Widget baru dipelajari satu per satu mulai Pertemuan 5. Pada pertemuan ini, cukup kenal namanya dulu.

Satu keunggulan Flutter yang langsung terasa saat praktik adalah *hot reload*: perubahan kode bisa langsung terlihat di emulator tanpa menjalankan ulang aplikasi dari awal. Fitur ini dicoba pada Bagian 8.

## 2. Bahasa Dart

Flutter hanya menggunakan satu bahasa pemrograman, yaitu **Dart**.

Dart juga dikembangkan oleh Google. Dart adalah bahasa berbasis pemrograman berorientasi objek (*object-oriented programming* / OOP), dan cara menulisnya terasa mirip JavaScript dan Java.

Pembagian perannya sederhana:

| Bagian | Perannya |
| --- | --- |
| Dart | Bahasa untuk menulis logika dan tampilan aplikasi |
| Flutter | *Framework* yang menyediakan alat dan komponennya |

Pada pertemuan ini, sintaks Dart belum perlu dihafal. Cukup pahami dulu posisinya: setiap kode yang ditulis di project Flutter adalah kode Dart.

Dasar bahasa Dart dipelajari bertahap pada tiga pertemuan berikutnya:

- Pertemuan 2: variabel dan tipe data.
- Pertemuan 3: kondisi dan perulangan.
- Pertemuan 4: *class* dan objek.

Sebagai gambaran paling awal, program Dart paling sederhana hanya menampilkan teks seperti ini, dan bisa langsung dicoba di **DartPad** di browser:

```dart
void main() {
  print('Halo, Dart!');
}
```

Hasilnya:

```text
Halo, Dart!
```

Baris `void main() { ... }` adalah bagian yang pertama dijalankan Dart. Fungsi `print()` dipakai untuk menampilkan teks ke layar. Keduanya dipakai lagi terus-menerus pada Pertemuan 2 sampai 4.

## 3. Alat yang disiapkan

Untuk pemula, hanya ada tiga alat utama yang perlu disiapkan. Ikuti panduan resmi di dokumentasi Flutter, lalu sesuaikan dengan sistem operasi yang dipakai, Windows atau macOS.

| Alat | Fungsi untuk pemula |
| --- | --- |
| Flutter SDK | Alat inti untuk membuat, menjalankan, dan meng-*compile* project Flutter |
| Android Studio | Menyediakan Android *emulator* dan perangkat pendukung untuk menjalankan aplikasi Android |
| Visual Studio Code | *Text editor* ringan untuk menulis kode dan membuat project dari satu tempat |

Tempat mengunduhnya:

- Flutter SDK: dari dokumentasi resmi Flutter di flutter.dev.
- Android Studio: dari developer.android.com/studio.
- Visual Studio Code: dari code.visualstudio.com/download.

Khusus pengguna macOS, untuk kebutuhan iOS juga dikenalkan Xcode. Pengguna Windows cukup fokus pada Android terlebih dahulu, karena itu platform yang paling mudah untuk mencoba aplikasi pertama.

## 4. Langkah instalasi

Lakukan langkah berikut secara berurutan:

1. Buka dokumentasi Flutter, pilih sistem operasi yang dipakai, lalu unduh dan pasang Flutter SDK.
2. Instal Android Studio.
3. Instal Visual Studio Code.
4. Di Android Studio, instal plugin **Dart** dan **Flutter**.
5. Di Visual Studio Code, instal *extension* **Dart** dan **Flutter** juga.

Setelah langkah ini selesai, project sudah bisa dibuat langsung dari Visual Studio Code.

Kesalahan yang paling sering terjadi: *extension* Flutter di Visual Studio Code belum terpasang, sehingga perintah pembuatan project tidak muncul. Jika itu terjadi, kembali ke langkah 5, instal *extension*-nya, lalu tutup dan buka kembali Visual Studio Code.

### Periksa pemahaman sebelum praktik

Jawab singkat, satu sampai dua kalimat untuk tiap pertanyaan:

1. Apa perbedaan peran Flutter SDK dan Visual Studio Code?
2. Mengapa plugin dan *extension* Dart serta Flutter perlu dipasang di Android Studio dan di Visual Studio Code?
3. Jika memakai Windows, platform apa yang paling mudah untuk mencoba aplikasi pertama?

## 5. Membuat project pertama

Project baru dibuat dari Visual Studio Code dengan langkah berikut:

1. Buka Visual Studio Code, lalu tekan **F1**.
2. Ketik dan pilih **Flutter: Create New Application Project**.
3. Pilih folder tempat project akan disimpan.
4. Beri nama project, misalnya `aplikasi_pertama`, lalu tekan **Enter**.
5. Tunggu sampai Flutter SDK selesai membuat kode bawaan project.

Aturan nama project yang sederhana: gunakan huruf kecil semua, dan pisahkan kata dengan garis bawah, contohnya `aplikasi_pertama` atau `latihan_flutter_01`. Jangan memakai spasi.

Setelah project jadi, jangan khawatir dengan semua folder yang muncul. Untuk pertemuan pertama, fokus hanya pada folder `lib`. Di folder itulah kode yang menghasilkan tampilan aplikasi berada.

## 6. Struktur project: folder lib dan file main.dart

Di dalam folder `lib` ada satu file utama bernama `main.dart`. File inilah yang pertama dibaca saat aplikasi dijalankan.

Isi bawaan `main.dart` pada project baru adalah aplikasi *counter*: ada teks penjelas dan satu tombol, dan setiap kali tombol ditekan, angkanya bertambah satu.

Tampilan sederhana ini memang disengaja. Tujuannya supaya mahasiswa bisa fokus pada alur membuat dan menjalankan project, bukan pada logika yang rumit.

Untuk pertemuan ini, dari seluruh isi `main.dart` cukup kenali tiga hal:

| Bagian | Artinya secara sederhana |
| --- | --- |
| `void main()` | Bagian yang pertama dijalankan saat aplikasi dibuka |
| `runApp(...)` | Perintah untuk menampilkan aplikasi ke layar |
| Teks di dalam file | Teks inilah yang nanti diubah untuk mencoba *hot reload* |

Struktur aplikasi dan widget dasar seperti `MaterialApp`, `Scaffold`, `AppBar`, dan `Text` dibahas pelan-pelan pada Pertemuan 5.

## 7. Menjalankan project di emulator atau HP

Setelah project dibuat, jalankan dengan langkah berikut:

1. Pilih dulu *emulator* atau *device* tujuan. Di Windows, gunakan Android *emulator*. Di macOS, bisa memakai iPhone *simulator* atau Android *emulator*.
2. Sebagai pilihan lain, HP fisik bisa dipakai melalui *USB debugging*.
3. Jalankan aplikasi dengan perintah *run* di Visual Studio Code.
4. Tunggu sampai proses instal selesai dan aplikasi tampil di *emulator* atau HP.

Jika aplikasi *counter* bawaan sudah tampil dan tombolnya bisa ditekan, berarti project pertama sudah berhasil dijalankan. Itulah hasil praktik utama pertemuan ini.

## 8. Hot reload

*Hot reload* adalah fitur untuk melihat perubahan kode secara langsung, tanpa menjalankan ulang aplikasi dari awal.

Coba dalam satu menit:

1. Cari teks bawaan aplikasi *counter* di folder `lib`, di dalam file `main.dart`.
2. Ubah teks tersebut menjadi kalimat sendiri, misalnya nama dan NIM kamu, atau kalimat tentang berapa kali tombol sudah diklik.
3. Simpan file-nya.
4. Lihat *emulator*: tampilannya langsung berubah tanpa perlu menjalankan ulang aplikasi dari awal.

Jika aplikasi belum berubah setelah file disimpan, periksa dua hal:

- File yang diubah benar-benar file di folder `lib` yang sedang dipakai project ini.
- Aplikasi masih dalam keadaan berjalan di *emulator*.

Dengan *hot reload*, proses mencoba-coba di Flutter terasa cepat: ubah kode, simpan, lalu langsung lihat hasilnya.

## 9. Contoh program lengkap: aplikasi pertama

Program berikut adalah bentuk paling sederhana dari aplikasi pertama: hanya menampilkan judul di bagian atas dan satu teks di tengah layar. Program ini bukan kode bawaan *counter*, supaya isinya lebih mudah dibaca untuk pertemuan pertama.

Ganti seluruh isi file `lib/main.dart` pada project pertamamu dengan kode ini, simpan, lalu jalankan lagi.

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Aplikasi Pertama'),
        ),
        body: const Center(
          child: Text('Halo, Flutter!'),
        ),
      ),
    );
  }
}
```

### Hasil yang ditampilkan

```text
[Aplikasi Pertama          ]  <- judul pada AppBar
          Halo, Flutter!      <- teks di tengah layar
```

### Penjelasan singkat program

- `import 'package:flutter/material.dart';` adalah baris untuk memakai komponen tampilan Flutter yang sudah siap pakai.
- `void main()` adalah bagian yang pertama dijalankan, sama seperti pada program Dart di Bagian 2. Di sini isinya hanya satu perintah: `runApp(const MyApp());` untuk menampilkan aplikasi.
- `MyApp` adalah *class* untuk aplikasi ini. Kata *class* akan dipelajari pelan-pelan pada Pertemuan 4, jadi pada pertemuan ini belum perlu dihafal cara membuatnya.
- `MaterialApp` adalah pembungkus utama aplikasi.
- `Scaffold` adalah kerangka satu halaman: ada bagian atas dan bagian isi.
- `AppBar` adalah bagian atas halaman, isinya judul `Aplikasi Pertama`.
- `Text('Halo, Flutter!')` adalah teks yang ditampilkan, dan `Center` membuatnya berada di tengah layar.

Semua bagian tampilan ini, yaitu *widget*, dibahas satu per satu mulai Pertemuan 5. Pada pertemuan ini cukup jalankan programnya, lalu coba *hot reload*: ubah teks `Halo, Flutter!` menjadi nama kamu sendiri, simpan file-nya, dan perhatikan teks di *emulator* langsung berubah.

## Ringkasan

- Flutter adalah SDK dan *framework* dari Google untuk membuat aplikasi Android, iOS, dan web dari satu *codebase*.
- Dart adalah satu-satunya bahasa yang dipakai di Flutter, dipakai untuk menulis logika dan tampilan aplikasi.
- Alat utama untuk pemula ada tiga: Flutter SDK sebagai alat inti, Android Studio untuk *emulator* Android, dan Visual Studio Code untuk menulis kode.
- Plugin dan *extension* Dart serta Flutter dipasang di Android Studio dan di Visual Studio Code.
- Project dibuat dari Visual Studio Code dengan perintah *Flutter: Create New Application Project*, dan kode utamanya ada di folder `lib`, pada file `main.dart`.
- *Hot reload* membuat perubahan kode langsung terlihat di *emulator* setelah file disimpan, tanpa menjalankan ulang aplikasi dari awal.

## Latihan mandiri

Kerjakan sendiri mengikuti langkah pada bahan ajar ini. Latihan ini membutuhkan waktu sekitar 30–45 menit.

1. Siapkan Flutter SDK, Android Studio, dan Visual Studio Code, lengkap dengan plugin dan *extension* Dart serta Flutter.
2. Buat project baru bernama `latihan_flutter_01` dari Visual Studio Code.
3. Jalankan project di *emulator* atau HP sampai aplikasi *counter* bawaan tampil, lalu tekan tombolnya dan pastikan angkanya bertambah.
4. Ubah teks pada aplikasi *counter* menjadi nama dan NIM kamu, simpan file-nya, dan buktikan *hot reload* bekerja.
5. Ganti isi `lib/main.dart` dengan contoh program lengkap pada Bagian 9, jalankan lagi, ubah teks `Halo, Flutter!` menjadi namamu sendiri dengan *hot reload*, lalu ambil tangkapan layar hasil akhirnya sebagai bukti praktik.

Simpan hasil latihanmu. Project pertama ini akan dipakai lagi pada pertemuan berikutnya sebagai tempat mencoba dasar bahasa Dart.

## Referensi pendamping

- Silabus Pemrograman Mobile — Pertemuan 1: Pengenalan Flutter, apa itu Flutter dan Dart, instalasi Flutter, Android Studio, dan VS Code, membuat dan menjalankan project pertama, *hot reload*, dengan praktik project pertama berhasil dijalankan di *emulator* atau HP.
- Playlist **Tutorial Flutter Bahasa Indonesia** — Kuldii Project (YouTube), video pembuka seri: FLUTTER 01 Introduction to Flutter, sesuai urutan pertemuan.
- Dokumentasi resmi Flutter, Android Studio, dan Visual Studio Code, dipakai untuk langkah instalasi sesuai sistem operasi yang digunakan.
