# Bahan Ajar Pertemuan 2 — Dasar Dart: Variabel dan Tipe Data

## Identitas pertemuan

| Komponen | Keterangan |
| --- | --- |
| Mata kuliah | Pemrograman Mobile |
| Bobot | 4 SKS |
| Pertemuan | 2 dari 14 pertemuan |
| Topik | Dasar Dart — variabel dan tipe data |
| Pertemuan sebelumnya | Pertemuan 1 — Pengenalan Flutter |
| Praktik | Program Dart sederhana menampilkan data mahasiswa |

## Tujuan pembelajaran

Setelah mengikuti pertemuan ini, mahasiswa mampu:

1. Menjelaskan apa itu variabel dengan bahasa sendiri.
2. Menulis variabel Dart dengan nama dan tipe data yang benar.
3. Menggunakan tipe data `String`, `int`, `double`, dan `bool`.
4. Membedakan `var`, `final`, dan `const`.
5. Menggunakan operator dasar: aritmatika, perbandingan, dan logika.
6. Menampilkan data ke layar dengan fungsi `print()`.

## Cara menggunakan bahan ajar ini

Baca materi dari atas ke bawah, lalu coba setiap contoh kode. Semua contoh bisa dicoba tanpa instal aplikasi tambahan:

- Buka **DartPad** di browser, hapus isi editornya, lalu salin contoh kode ke dalamnya dan tekan **Run**.
- Atau buat file Dart baru di project console, misalnya `main.dart`, lalu jalankan file tersebut.

Tidak perlu membuat tampilan Flutter dulu. Pada pertemuan ini kita hanya belajar dasar bahasa Dart.

---

## 1. Apa itu variabel?

Variabel adalah tempat untuk menyimpan data di dalam program.

Bayangkan variabel seperti kotak yang diberi nama. Kotak itu berisi satu nilai, dan kita bisa memanggil nilainya dengan menyebut nama kotaknya.

Contoh dalam kehidupan sehari-hari:

- Nama mahasiswa disimpan di variabel `nama`.
- Umur disimpan di variabel `umur`.
- Nilai IPK disimpan di variabel `ipk`.

Dengan variabel, program tidak perlu menulis data yang sama berulang-ulang. Cukup tulis nama variabelnya.

## 2. Cara menulis variabel

Cara menulis variabel di Dart mengikuti pola ini:

```dart
tipeData namaVariabel = nilai;
```

Contoh:

```dart
String nama = 'Budi';
int umur = 20;
```

Artinya:

- `String` dan `int` adalah tipe data.
- `nama` dan `umur` adalah nama variabel.
- `'Budi'` dan `20` adalah nilai yang disimpan.
- Tanda `=` artinya memasukkan nilai ke variabel.
- Setiap baris perintah diakhiri tanda titik koma `;`.

### Aturan memberi nama variabel

- Nama harus jelas dan menggambarkan isinya, contoh: `nama`, `umur`, `ipk`.
- Gunakan huruf kecil di awal, lalu huruf besar untuk kata berikutnya. Gaya ini disebut *camelCase*, contoh: `namaMahasiswa`, `statusAktif`.
- Tidak boleh diawali angka. `nama1` boleh, `1nama` tidak boleh.
- Tidak boleh memakai spasi. Gunakan `namaMahasiswa`, bukan `nama mahasiswa`.
- Bedakan huruf besar dan kecil: `Nama` dan `nama` dianggap berbeda.


## 3. Tipe data dasar

Tipe data menentukan jenis nilai yang boleh disimpan di variabel.

| Tipe data | Untuk menyimpan | Contoh nilai |
| --- | --- | --- |
| `String` | Teks | `'Budi'`, `"2201010001"` |
| `int` | Bilangan bulat | `20`, `2024` |
| `double` | Bilangan desimal | `3.75`, `165.5` |
| `bool` | Benar atau salah | `true`, `false` |

### a. String — untuk teks

`String` dipakai untuk teks. Teks harus ditulis di dalam tanda kutip.

```dart
String nama = 'Budi Santoso';
String nim = '2201010001';
```

NIM ditulis sebagai `String`, bukan angka, karena NIM tidak pernah dihitung. NIM hanya dibaca sebagai teks, sama seperti nomor telepon.

Tanda kutip satu `'...'` dan kutip dua `"..."` sama-sama boleh dipakai.

### b. int — untuk bilangan bulat

`int` dipakai untuk bilangan bulat, tanpa koma.

```dart
int umur = 20;
int jumlahSks = 4;
```

### c. double — untuk bilangan desimal

`double` dipakai untuk bilangan yang memiliki bagian desimal. Di Dart, desimal ditulis dengan titik, bukan koma.

```dart
double ipk = 3.75;
double tinggiBadan = 165.5;
```

Tulis `3.75`, bukan `3,75`.

### d. bool — untuk benar atau salah

`bool` hanya memiliki dua nilai: `true` (benar) dan `false` (salah). Nilai ini tidak memakai tanda kutip.

```dart
bool statusAktif = true;
bool sudahLulus = false;
```

## 4. var, final, dan const

Selain menulis tipe data secara langsung, ada tiga kata lain untuk membuat variabel.

| Kata kunci | Artinya | Nilainya bisa diubah? |
| --- | --- | --- |
| `var` | Tipe data ditebak dari nilai pertama | Ya |
| `final` | Diisi satu kali | Tidak, setelah diisi |
| `const` | Nilai tetap sejak awal program | Tidak |

### a. var

Dengan `var`, kita tidak perlu menulis tipe data. Dart akan menebaknya dari nilai pertama.

```dart
var nama = 'Budi'; // ditebak sebagai String
var umur = 20; // ditebak sebagai int
```

Setelah ditebak, tipenya tidak bisa diganti. Baris berikut akan error:

```dart
var umur = 20;
umur = 'dua puluh'; // error, umur sudah dianggap int
```

Gunakan `var` untuk contoh singkat. Untuk belajar, menulis tipe data secara langsung lebih mudah dibaca.

### b. final

`final` dipakai untuk nilai yang diisi satu kali, lalu tidak diubah lagi.

```dart
final String nim = '2201010001';
```

### c. const

`const` dipakai untuk nilai yang sudah pasti tetap sejak awal dan tidak akan berubah selama program berjalan.

```dart
const int sksMataKuliah = 4;
const String namaMataKuliah = 'Pemrograman Mobile';
```

Perbedaan paling sederhana untuk diingat: `final` dan `const` sama-sama tidak bisa diubah setelah diisi, sedangkan `var` masih bisa diubah selama tipenya sama.

```dart
var kota = 'Jakarta';
kota = 'Bandung'; // boleh, tetap String
```


## 5. Operator dasar

Operator adalah simbol untuk mengolah nilai. Ada tiga kelompok operator dasar.

### a. Operator aritmatika — untuk menghitung

| Operator | Arti | Contoh | Hasil |
| ---: | --- | --- | ---: |
| `+` | Tambah | `5 + 3` | 8 |
| `-` | Kurang | `5 - 3` | 2 |
| `*` | Kali | `5 * 3` | 15 |
| `/` | Bagi | `5 / 2` | 2.5 |
| `~/` | Bagi bulat | `5 ~/ 2` | 2 |
| `%` | Sisa bagi | `5 % 2` | 1 |

Contoh:

```dart
int nilaiTugas = 80;
int nilaiUjian = 90;
double nilaiRataRata = (nilaiTugas + nilaiUjian) / 2;

print(nilaiRataRata); // 85.0
```

Hasil bagi dengan `/` selalu berupa `double`, walaupun angkanya bulat.

### b. Operator perbandingan — untuk membandingkan

Hasil operator perbandingan selalu `true` atau `false`.

| Operator | Arti | Contoh | Hasil |
| ---: | --- | --- | --- |
| `==` | Sama dengan | `umur == 20` | tergantung nilai `umur` |
| `!=` | Tidak sama dengan | `umur != 20` | tergantung nilai `umur` |
| `>` | Lebih besar | `ipk > 3.5` | tergantung nilai `ipk` |
| `<` | Lebih kecil | `ipk < 3.5` | tergantung nilai `ipk` |
| `>=` | Lebih besar atau sama dengan | `ipk >= 3.5` | tergantung nilai `ipk` |
| `<=` | Lebih kecil atau sama dengan | `ipk <= 3.5` | tergantung nilai `ipk` |

Perhatikan bedanya:

- `=` untuk memasukkan nilai ke variabel.
- `==` untuk membandingkan dua nilai.

```dart
double ipk = 3.75;
bool ipkTinggi = ipk >= 3.5;

print(ipkTinggi); // true
```

### c. Operator logika — untuk menggabungkan kondisi

Operator logika dipakai untuk nilai `bool`.

| Operator | Arti | Kapan hasilnya `true` |
| --- | --- | --- |
| `&&` | Dan | Jika kedua sisi `true` |
| `\|\|` | Atau | Jika salah satu sisi `true` |
| `!` | Tidak / kebalikan | Jika nilai awalnya `false` |

Contoh:

```dart
bool statusAktif = true;
double ipk = 3.75;

bool bolehWisuda = statusAktif && ipk >= 3.5;
bool tidakAktif = !statusAktif;

print(bolehWisuda); // true
print(tidakAktif); // false
```

## 6. Fungsi print

`print()` dipakai untuk menampilkan nilai ke layar atau konsol. Inilah cara paling sederhana untuk melihat hasil program.

```dart
print('Halo, Dart!');
print(20);
```

### Menampilkan variabel di dalam teks

Tulis tanda `$` diikuti nama variabel di dalam teks. Cara ini disebut *string interpolation*.

```dart
String nama = 'Budi';
int umur = 20;

print('Nama saya $nama');
print('Umur saya $umur tahun');
```

Hasilnya:

```text
Nama saya Budi
Umur saya 20 tahun
```

Jika yang ditampilkan adalah hasil hitungan, bungkus dengan `${ }`:

```dart
int a = 5;
int b = 3;

print('Hasil 5 + 3 = ${a + b}');
```

Hasilnya:

```text
Hasil 5 + 3 = 8
```


## 7. Contoh program lengkap: data mahasiswa

Program berikut menggabungkan semua materi pertemuan ini: variabel, tipe data `String`, `int`, `double`, dan `bool`, serta `final`, operator, dan `print()`.

Salin seluruh kode ini ke DartPad atau ke file `main.dart`, lalu jalankan.

```dart
void main() {
  // Data mahasiswa
  String nama = 'Budi Santoso';
  final String nim = '2201010001';
  int umur = 20;
  double ipk = 3.75;
  bool statusAktif = true;

  // Operator perbandingan dan logika
  bool ipkTinggi = ipk >= 3.5;
  bool mahasiswaAktifDanBerprestasi = statusAktif && ipkTinggi;

  // Operator aritmatika: perkiraan tahun lulus sederhana
  int tahunMasuk = 2022;
  int lamaKuliah = 4;
  int tahunLulus = tahunMasuk + lamaKuliah;

  // Menampilkan data dengan print
  print('=== Data Mahasiswa ===');
  print('Nama         : $nama');
  print('NIM          : $nim');
  print('Umur         : $umur tahun');
  print('IPK          : $ipk');
  print('Status aktif : $statusAktif');
  print('IPK >= 3.5   : $ipkTinggi');
  print('Aktif dan IPK tinggi: $mahasiswaAktifDanBerprestasi');
  print('Perkiraan tahun lulus: $tahunLulus');
}
```

### Hasil yang ditampilkan

```text
=== Data Mahasiswa ===
Nama         : Budi Santoso
NIM          : 2201010001
Umur         : 20 tahun
IPK          : 3.75
Status aktif : true
IPK >= 3.5   : true
Aktif dan IPK tinggi: true
Perkiraan tahun lulus: 2026
```

### Penjelasan singkat program

- Semua perintah ditulis di dalam `void main() { ... }`. Bagian inilah yang pertama dijalankan Dart.
- `nama`, `nim`, `umur`, `ipk`, dan `statusAktif` menyimpan data mahasiswa dengan tipe data yang berbeda.
- `nim` memakai `final` karena NIM mahasiswa tidak berubah.
- `ipk >= 3.5` adalah operator perbandingan, hasilnya disimpan di variabel `bool` bernama `ipkTinggi`.
- `statusAktif && ipkTinggi` adalah operator logika `&&` (dan).
- `tahunMasuk + lamaKuliah` adalah operator aritmatika `+` (tambah).
- Setiap baris `print()` menampilkan satu baris data. Tanda `$` menyisipkan nilai variabel ke dalam teks.

Coba ubah nilai `ipk` menjadi `3.20`, lalu jalankan lagi. Perhatikan baris `IPK >= 3.5` dan `Aktif dan IPK tinggi` berubah menjadi `false`.

## Ringkasan

- Variabel adalah tempat menyimpan data, ditulis dengan pola `tipeData namaVariabel = nilai;`.
- `String` untuk teks, `int` untuk bilangan bulat, `double` untuk bilangan desimal, dan `bool` untuk `true` atau `false`.
- `var` menebak tipe data dari nilai pertama dan masih bisa diubah, sedangkan `final` dan `const` tidak bisa diubah setelah diisi.
- Operator aritmatika untuk menghitung, operator perbandingan untuk membandingkan, dan operator logika untuk menggabungkan nilai `bool`.
- `print()` menampilkan data ke layar, dan `$namaVariabel` menyisipkan nilai variabel ke dalam teks.

## Latihan mandiri

Kerjakan sendiri tanpa melihat contoh di atas, lalu jalankan di DartPad.

1. Buat program baru dengan `void main()` yang menampilkan data diri kamu sendiri: nama, NIM, umur, IPK, dan status aktif. Gunakan `String`, `int`, `double`, dan `bool`.
2. Tambahkan variabel `tahunMasuk` bertipe `int`, lalu hitung perkiraan tahun lulus dengan operator `+` dan tampilkan hasilnya dengan `print()`.
3. Buat variabel `bool` bernama `ipkDiAtasTiga` dari perbandingan `ipk > 3.0`, lalu tampilkan hasilnya.
4. Ganti NIM pada program kamu menjadi `final`, jalankan lagi, dan pastikan program tetap berjalan tanpa error.
5. Ubah satu nilai saja, misalnya `statusAktif` menjadi `false`, jalankan lagi, dan tulis dalam 1–2 kalimat apa yang berubah pada hasil tampilannya.

Simpan hasil latihanmu. Pola menampilkan data seperti ini akan dipakai lagi pada pertemuan berikutnya saat belajar kondisi dan perulangan.

## Referensi pendamping

- Silabus Pemrograman Mobile — Pertemuan 2: Dasar Dart, variabel dan tipe data, dengan praktik program Dart sederhana menampilkan data mahasiswa.
- Playlist **Tutorial Flutter Bahasa Indonesia** — Kuldii Project (YouTube), video materi dasar Dart sesuai urutan pertemuan.
