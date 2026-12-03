# Bahan Ajar Pertemuan 3 — Dasar Dart: Kondisi dan Perulangan

## Identitas pertemuan

| Komponen | Keterangan |
| --- | --- |
| Mata kuliah | Pemrograman Mobile |
| Bobot | 4 SKS |
| Pertemuan | 3 dari 14 pertemuan |
| Topik | Dasar Dart — kondisi dan perulangan |
| Pertemuan sebelumnya | Pertemuan 2 — Dasar Dart: variabel dan tipe data |
| Praktik | Program nilai: menentukan lulus atau tidak lulus |

## Tujuan pembelajaran

Setelah mengikuti pertemuan ini, mahasiswa mampu:

1. Menjelaskan apa itu kondisi dan perulangan dengan bahasa sendiri.
2. Membuat keputusan dalam program dengan `if`, `if-else`, dan `if-else if-else`.
3. Memilih salah satu dari banyak pilihan dengan `switch`.
4. Mengulang perintah dengan perulangan `for` dan `while`.
5. Membuat dan memanggil *function* sederhana.
6. Membuat program nilai yang menentukan lulus atau tidak lulus.

## Cara menggunakan bahan ajar ini

Baca materi dari atas ke bawah, lalu coba setiap contoh kode. Semua contoh bisa dicoba tanpa instal aplikasi tambahan:

- Buka **DartPad** di browser, hapus isi editornya, lalu salin contoh kode ke dalamnya dan tekan **Run**.
- Atau buat file Dart baru di project console, misalnya `main.dart`, lalu jalankan file tersebut.

Tidak perlu membuat tampilan Flutter dulu. Pada pertemuan ini kita masih belajar dasar bahasa Dart, melanjutkan variabel dan tipe data dari Pertemuan 2.

---

## 1. Apa itu kondisi?

Kondisi adalah cara program membuat keputusan.

Dalam kehidupan sehari-hari, kita sering membuat keputusan seperti ini:

- Jika nilai 60 atau lebih, maka lulus.
- Jika nilai di bawah 60, maka tidak lulus.

Program juga bisa melakukan hal yang sama. Program memeriksa satu kondisi, lalu menjalankan perintah yang sesuai dengan hasil pemeriksaan itu.

Hasil pemeriksaan kondisi selalu berupa `bool`, yaitu `true` (benar) atau `false` (salah), sama seperti yang dipelajari pada Pertemuan 2.

## 2. if

`if` artinya "jika". Perintah di dalam `if` hanya dijalankan jika kondisinya `true`.

```dart
void main() {
  int nilai = 75;

  if (nilai >= 60) {
    print('Lulus');
  }
}
```

Hasilnya:

```text
Lulus
```

Penjelasan:

- `nilai >= 60` adalah kondisinya. Karena `75 >= 60` adalah `true`, perintah di dalamnya dijalankan.
- Perintah yang dijalankan ditulis di dalam tanda kurung kurawal `{ }`.
- Jika kondisinya `false`, perintah di dalam `if` dilewati dan tidak ada yang ditampilkan.

Coba ubah `nilai` menjadi `50`, lalu jalankan lagi. Kali ini tidak ada hasil yang ditampilkan, karena kondisinya `false`.

## 3. if-else

Sering kali kita butuh dua pilihan: satu jika kondisi benar, dan satu lagi jika kondisi salah. Untuk itu dipakai `if-else`.

`else` artinya "selain itu" atau "jika tidak".

```dart
void main() {
  int nilai = 50;

  if (nilai >= 60) {
    print('Lulus');
  } else {
    print('Tidak lulus');
  }
}
```

Hasilnya:

```text
Tidak lulus
```

Penjelasan:

- Jika `nilai >= 60` hasilnya `true`, program menampilkan `Lulus`.
- Jika hasilnya `false`, program menjalankan bagian `else` dan menampilkan `Tidak lulus`.
- Salah satu dari dua bagian itu pasti dijalankan, tidak pernah keduanya.

Inilah pola dasar yang akan sering dipakai nanti, misalnya untuk memeriksa login: jika username dan password benar, masuk ke halaman utama; jika salah, tampilkan pesan error.

## 4. if - else if - else

Jika pilihannya lebih dari dua, tambahkan `else if` di tengahnya.

Contoh berikut menentukan predikat dari nilai:

```dart
void main() {
  int nilai = 75;

  if (nilai >= 80) {
    print('Predikat A');
  } else if (nilai >= 70) {
    print('Predikat B');
  } else if (nilai >= 60) {
    print('Predikat C');
  } else {
    print('Predikat D');
  }
}
```

Hasilnya:

```text
Predikat B
```

Cara membacanya dari atas ke bawah:

1. Apakah `nilai >= 80`? Tidak, nilai adalah 75.
2. Apakah `nilai >= 70`? Ya. Program menampilkan `Predikat B` dan berhenti memeriksa pilihan di bawahnya.
3. Pilihan `else if` dan `else` berikutnya tidak lagi diperiksa.

Urutan pemeriksaan selalu dari atas ke bawah, jadi tulis kondisi yang paling besar dulu, seperti pada contoh di atas.

## 5. switch

`switch` dipakai jika kita memilih berdasarkan satu nilai yang pasti, misalnya nomor menu atau kode hari. Bentuk ini lebih rapi daripada menulis banyak `else if` untuk nilai yang sama persis.

```dart
void main() {
  int kodeHari = 1;

  switch (kodeHari) {
    case 1:
      print('Senin');
      break;
    case 2:
      print('Selasa');
      break;
    case 3:
      print('Rabu');
      break;
    default:
      print('Hari lain');
  }
}
```

Hasilnya:

```text
Senin
```

Penjelasan:

- `switch (kodeHari)` artinya kita memeriksa nilai dari variabel `kodeHari`.
- Setiap `case` adalah satu pilihan nilai.
- `break` artinya berhenti setelah pilihan itu selesai dijalankan. Jangan lupa menulis `break` di akhir setiap `case`.
- `default` dijalankan jika tidak ada `case` yang cocok, mirip seperti `else`.

Gunakan `switch` untuk pilihan nilai yang pasti seperti kode atau nomor menu. Gunakan `if-else if` untuk perbandingan seperti `>=` dan `<=`.

## 6. Apa itu perulangan?

Perulangan adalah cara menjalankan perintah yang sama berkali-kali, tanpa menulis perintah itu berulang-ulang.

Contoh dalam kehidupan sehari-hari:

- Menampilkan nomor absen 1 sampai 30.
- Menampilkan daftar data mahasiswa satu per satu.

Tanpa perulangan, kita harus menulis `print()` sebanyak 30 kali. Dengan perulangan, cukup tulis satu kali, lalu tentukan berapa kali perintah itu diulang.

Di Dart ada dua perulangan dasar yang dipelajari pada pertemuan ini: `for` dan `while`.

## 7. for

`for` dipakai jika jumlah perulangannya sudah diketahui dari awal, misalnya mengulang tepat 5 kali.

```dart
void main() {
  for (int i = 1; i <= 5; i++) {
    print('Nomor absen $i');
  }
}
```

Hasilnya:

```text
Nomor absen 1
Nomor absen 2
Nomor absen 3
Nomor absen 4
Nomor absen 5
```

Bagian di dalam tanda kurung `for` ada tiga, dipisahkan tanda titik koma `;`:

| Bagian | Contoh | Artinya |
| --- | --- | --- |
| Awal | `int i = 1` | Nilai awal penghitung, dijalankan satu kali di awal |
| Kondisi | `i <= 5` | Perulangan diteruskan selama kondisi ini `true` |
| Perubahan | `i++` | Nilai penghitung ditambah 1 setiap selesai satu putaran |

`i++` adalah cara singkat menulis `i = i + 1`.

Cara kerja contoh di atas:

1. `i` dimulai dari 1. Karena `1 <= 5` adalah `true`, perintah dijalankan.
2. `i` ditambah 1 menjadi 2, diperiksa lagi, lalu dijalankan lagi.
3. Begitu seterusnya sampai `i` menjadi 6. Karena `6 <= 5` adalah `false`, perulangan berhenti.

Perhatian: jika kondisi tidak pernah menjadi `false`, perulangan tidak akan berhenti. Pastikan nilai penghitung selalu berubah mendekati kondisi berhenti, seperti `i++` pada contoh di atas.

## 8. while

`while` artinya "selama". Perulangan ini diteruskan selama kondisinya `true`. `while` cocok dipakai jika jumlah perulangannya belum diketahui dari awal.

```dart
void main() {
  int i = 1;

  while (i <= 5) {
    print('Nomor absen $i');
    i++;
  }
}
```

Hasilnya sama dengan contoh `for` di atas:

```text
Nomor absen 1
Nomor absen 2
Nomor absen 3
Nomor absen 4
Nomor absen 5
```

Perbedaan cara menulisnya:

- Pada `while`, variabel penghitung dibuat sebelum perulangan dimulai.
- Kondisi ditulis di dalam tanda kurung `while (...)`.
- Perubahan nilai penghitung, yaitu `i++;`, ditulis di dalam blok perulangan. Baris ini jangan sampai lupa, karena jika lupa, nilai `i` tidak pernah berubah dan perulangan tidak akan berhenti.

Patokan sederhana untuk memilih:

- Jumlah perulangan sudah diketahui, misalnya 5 kali atau 10 kali: pakai `for`.
- Jumlah perulangan belum diketahui dan bergantung pada kondisi: pakai `while`.

## 9. Function sederhana

*Function* adalah kumpulan perintah yang diberi nama, supaya bisa dipakai berulang kali tanpa menulis ulang perintahnya.

Selama ini semua perintah kita tulis di dalam `void main()`. `main()` sendiri sebenarnya adalah sebuah *function*, yaitu *function* yang pertama dijalankan Dart.

Sekarang kita buat *function* kita sendiri.

### a. Function tanpa nilai balik

*Function* ini hanya menjalankan perintah, tanpa mengembalikan nilai.

```dart
void tampilkanJudul() {
  print('=== Program Nilai Mahasiswa ===');
}

void main() {
  tampilkanJudul();
  print('Nama: Budi Santoso');
}
```

Hasilnya:

```text
=== Program Nilai Mahasiswa ===
Nama: Budi Santoso
```

Penjelasan:

- `void tampilkanJudul()` adalah pembuatan *function*. Kata `void` artinya *function* ini tidak mengembalikan nilai.
- Perintahnya ditulis di dalam tanda kurung kurawal `{ }`.
- Menulis `tampilkanJudul();` di dalam `main()` artinya memanggil *function* itu, dan perintah di dalamnya dijalankan.
- *Function* boleh dipanggil berkali-kali dari tempat yang berbeda.

### b. Function dengan parameter

Parameter adalah data yang dikirim ke *function* saat *function* dipanggil, supaya *function* bisa mengolah data yang berbeda-beda.

```dart
void tampilkanNilai(String nama, int nilai) {
  print('Nilai $nama adalah $nilai');
}

void main() {
  tampilkanNilai('Budi', 75);
  tampilkanNilai('Siti', 50);
}
```

Hasilnya:

```text
Nilai Budi adalah 75
Nilai Siti adalah 50
```

`nama` dan `nilai` adalah parameter. Saat dipanggil dengan `'Budi'` dan `75`, parameter itu terisi nilai tersebut di dalam *function*.

### c. Function dengan nilai balik (return)

Jika *function* perlu mengembalikan hasil olahannya, ganti `void` dengan tipe data hasil, lalu gunakan kata `return`.

```dart
String cekStatus(int nilai) {
  if (nilai >= 60) {
    return 'Lulus';
  } else {
    return 'Tidak lulus';
  }
}

void main() {
  String hasil = cekStatus(75);
  print(hasil);
}
```

Hasilnya:

```text
Lulus
```

Penjelasan:

- `String` di depan `cekStatus` artinya *function* ini mengembalikan teks.
- `return 'Lulus';` mengembalikan teks `Lulus` dan menghentikan *function*.
- Hasilnya disimpan di variabel `hasil`, lalu ditampilkan dengan `print()`.

*Function* seperti ini sangat berguna: logika memeriksa lulus ditulis satu kali, lalu bisa dipakai untuk nilai berapa pun.

## 10. Contoh program lengkap: program nilai

Program berikut menggabungkan semua materi pertemuan ini: `if-else` di dalam *function*, *function* dengan parameter dan `return`, serta perulangan `for`.

Salin seluruh kode ini ke DartPad atau ke file `main.dart`, lalu jalankan.

```dart
String cekStatus(int nilai) {
  if (nilai >= 60) {
    return 'Lulus';
  } else {
    return 'Tidak lulus';
  }
}

void main() {
  // Bagian 1: memeriksa satu mahasiswa
  String nama = 'Budi Santoso';
  int nilai = 75;
  String status = cekStatus(nilai);

  print('=== Hasil Nilai ===');
  print('Nama  : $nama');
  print('Nilai : $nilai');
  print('Status: $status');
  print('');

  // Bagian 2: memeriksa beberapa nilai dengan perulangan for
  print('=== Contoh Nilai Lain ===');
  for (int contohNilai = 50; contohNilai <= 100; contohNilai += 10) {
    print('Nilai $contohNilai : ${cekStatus(contohNilai)}');
  }
}
```

### Hasil yang ditampilkan

```text
=== Hasil Nilai ===
Nama  : Budi Santoso
Nilai : 75
Status: Lulus

=== Contoh Nilai Lain ===
Nilai 50 : Tidak lulus
Nilai 60 : Lulus
Nilai 70 : Lulus
Nilai 80 : Lulus
Nilai 90 : Lulus
Nilai 100 : Lulus
```

### Penjelasan singkat program

- `cekStatus` adalah *function* yang menerima parameter `nilai` bertipe `int` dan mengembalikan `String`.
- Di dalam `cekStatus` ada `if-else`: jika nilai 60 atau lebih, hasilnya `Lulus`; jika tidak, hasilnya `Tidak lulus`.
- Pada Bagian 1, hasil `cekStatus(nilai)` disimpan di variabel `status`, lalu ditampilkan bersama nama dan nilai mahasiswa.
- Pada Bagian 2, perulangan `for` membuat nilai contoh mulai dari 50, lalu naik 10 setiap putaran (`contohNilai += 10` artinya `contohNilai = contohNilai + 10`), sampai 100.
- Setiap nilai contoh langsung diperiksa dengan `cekStatus(...)` yang sama, tanpa menulis ulang logika `if-else`.

Coba ubah nilai `nilai` pada Bagian 1 menjadi `55`, lalu jalankan lagi. Perhatikan baris `Status:` berubah menjadi `Tidak lulus`.

## Ringkasan

- Kondisi membuat program bisa membuat keputusan. Hasil pemeriksaan kondisi selalu `true` atau `false`.
- `if` menjalankan perintah hanya jika kondisi benar, `if-else` memberi dua pilihan, dan `if-else if-else` memberi lebih dari dua pilihan.
- `switch` memilih berdasarkan satu nilai yang pasti, dan setiap `case` diakhiri `break`.
- Perulangan menjalankan perintah yang sama berkali-kali: `for` jika jumlah perulangannya sudah diketahui, `while` jika bergantung pada kondisi.
- *Function* adalah kumpulan perintah bernama yang bisa dipanggil berulang kali. Parameter adalah data yang dikirim ke *function*, dan `return` mengembalikan hasil olahannya.
- Pola `if-else` di dalam *function*, seperti `cekStatus`, akan dipakai lagi nanti untuk memeriksa login dan mengolah data.

## Latihan mandiri

Kerjakan sendiri tanpa melihat contoh di atas, lalu jalankan di DartPad.

1. Buat program dengan `void main()` yang berisi variabel `nama` dan `nilai` milikmu sendiri. Gunakan `if-else` untuk menampilkan `Lulus` jika nilai 60 atau lebih, dan `Tidak lulus` jika di bawah 60.
2. Tambahkan `else if` pada program nomor 1 untuk menampilkan predikat: nilai 80 atau lebih predikat A, nilai 70 atau lebih predikat B, nilai 60 atau lebih predikat C, dan di bawah 60 predikat D.
3. Buat program `switch` yang menampilkan nama hari dari variabel `kodeHari`: 1 untuk Senin, 2 untuk Selasa, 3 untuk Rabu, dan `default` untuk `Hari lain`. Coba ganti kodenya dan jalankan lagi.
4. Buat dua program singkat: pertama, gunakan `for` untuk menampilkan angka 1 sampai 10; kedua, gunakan `while` untuk menampilkan hitung mundur dari 5 sampai 1.
5. Buat *function* `String cekStatus(int nilai)` seperti pada contoh program lengkap, lalu panggil *function* itu di dalam `main()` untuk tiga nilai yang berbeda dan tampilkan hasilnya dengan `print()`.

Simpan hasil latihanmu. Pola kondisi dan perulangan ini akan dipakai lagi pada pertemuan berikutnya saat belajar class, objek, dan daftar data.

## Referensi pendamping

- Silabus Pemrograman Mobile — Pertemuan 3: Dasar Dart, kondisi dan perulangan, dengan praktik program nilai untuk menentukan lulus atau tidak lulus.
- Playlist **Tutorial Flutter Bahasa Indonesia** — Kuldii Project (YouTube), video materi dasar Dart sesuai urutan pertemuan.
