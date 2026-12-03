# Kuis Dasar Dart — Pertemuan 1–4

## Identitas kuis

| Komponen | Keterangan |
| --- | --- |
| Mata kuliah | Pemrograman Mobile |
| Bobot | 4 SKS |
| Kuis | Kuis 1 — Dasar Dart |
| Materi yang diujikan | Pertemuan 1–4 |
| Pelaksanaan | **Pertemuan 4, di akhir pertemuan** |
| Durasi | 45 menit |
| Total nilai | 100 |

## Kapan kuis ini dilaksanakan, dan alasannya

Kuis ini dilaksanakan pada **Pertemuan 4**, setelah materi class dan objek selesai dibahas, bukan di setiap pertemuan.

Alasannya sederhana:

- Blok Dasar Dart baru lengkap di Pertemuan 4. Pertemuan 1 mengenalkan Flutter, Pertemuan 2 membahas variabel dan tipe data, Pertemuan 3 membahas kondisi dan perulangan, dan Pertemuan 4 menutupnya dengan class dan objek.
- Di Pertemuan 5 mahasiswa sudah masuk ke materi baru, yaitu struktur aplikasi dan widget dasar. Kuis harus selesai sebelum topik berganti.
- Hasil kuis di Pertemuan 4 memberi waktu untuk mengulang bagian yang belum dipahami sebelum UTS praktik pada Pertemuan 8.

### Usulan jadwal kuis satu semester

File ini berisi soal lengkap untuk Kuis 1. Kuis berikutnya diusulkan mengikuti pola yang sama, yaitu di akhir satu blok materi dan tidak berdekatan dengan UTS atau proyek akhir.

| Kuis | Pelaksanaan | Materi yang diujikan |
| --- | --- | --- |
| Kuis 1 | Pertemuan 4 | Pertemuan 1–4: pengenalan Flutter dan Dasar Dart |
| Kuis 2 | Pertemuan 7 | Pertemuan 5–7: widget dasar, layout, dan daftar data |
| Kuis 3 | Pertemuan 12 | Pertemuan 9–12: StatefulWidget, form login, navigasi, dan CRUD |
| Kuis 4 | Pertemuan 13 | Pertemuan 13: HTTP request dan REST API |

Pertemuan 8 tetap khusus untuk UTS praktik dan Pertemuan 14 tetap khusus untuk presentasi proyek akhir, jadi tidak ditambah kuis pada dua pertemuan tersebut.

## Petunjuk untuk mahasiswa

- Tulis nama, NIM, dan kelas di bagian atas lembar jawaban.
- Bagian A dan B dikerjakan tanpa membuka bahan ajar, buku, atau catatan.
- Bagian C boleh dikerjakan di DartPad atau di file `main.dart`.
- Baca setiap soal sampai selesai sebelum menjawab. Pada soal yang berisi kode, perhatikan nilai variabelnya terlebih dahulu.

Nama: ______________________  NIM: ______________________  Kelas: ____________

---

## Kisi-kisi soal

| Bagian | Bentuk soal | Jumlah | Nilai |
| --- | --- | ---: | ---: |
| A | Pilihan ganda | 20 soal | 60 |
| B | Uraian singkat | 5 soal | 20 |
| C | Praktik menulis kode | 1 soal | 20 |
|  | **Total** |  | **100** |

| Pertemuan | Materi | Nomor soal |
| --- | --- | --- |
| 1 | Pengenalan Flutter dan Dart, hot reload | A1–A3, B1 |
| 2 | Variabel, tipe data, `var`/`final`/`const`, operator, `print()` | A4–A9, B2 |
| 3 | `if-else`, `switch`, `for`, function | A10–A14, B3 |
| 4 | Class, objek, method, constructor, List, Map | A15–A20, B4–B5, C1 |

## Bagian A — Pilihan ganda (60 nilai)

Pilih satu jawaban yang paling benar. Setiap soal bernilai 3.

**1.** Flutter adalah …

- A. Bahasa pemrograman untuk membuat database
- B. Toolkit dari Google untuk membuat aplikasi mobile dari satu kode yang sama
- C. Aplikasi untuk menggambar desain tampilan
- D. Emulator Android untuk menjalankan aplikasi

**2.** Bahasa pemrograman yang dipakai untuk menulis kode Flutter adalah …

- A. Dart
- B. Java
- C. Python
- D. PHP

**3.** Hot reload pada Flutter berguna untuk …

- A. Menghapus project lalu membuat project baru
- B. Menginstal ulang Flutter SDK
- C. Melihat hasil perubahan kode tanpa menjalankan ulang aplikasi dari awal
- D. Mengganti nama aplikasi

**4.** NIM mahasiswa sebaiknya disimpan dengan tipe data `String`, bukan `int`, karena …

- A. NIM selalu berisi huruf
- B. NIM hanya dibaca sebagai teks dan tidak pernah dihitung
- C. `String` bisa menyimpan angka yang lebih besar
- D. `int` tidak bisa ditampilkan dengan `print()`

**5.** Tipe data yang tepat untuk menyimpan IPK dengan nilai `3.75` adalah …

- A. `int`
- B. `String`
- C. `bool`
- D. `double`

**6.** Penulisan variabel `bool` yang benar adalah …

- A. `bool statusAktif = true;`
- B. `bool statusAktif = 'true';`
- C. `bool statusAktif = "benar";`
- D. `bool statusAktif = 1;`

**7.** Perhatikan kode berikut.

```dart
final String nim = '2201010001';
nim = '2201010002';
```

Kode di atas akan error karena …

- A. NIM harus bertipe `int`
- B. Tanda titik koma kurang
- C. Nilai variabel `final` tidak bisa diubah setelah diisi
- D. Nama variabel harus diawali huruf besar

**8.** Hasil dari `5 % 2` adalah …

- A. 2,5
- B. 1
- C. 2
- D. 0

**9.** Perhatikan kode berikut.

```dart
int a = 5;
int b = 3;
print('Hasil = ${a + b}');
```

Hasil yang ditampilkan adalah …

- A. Hasil = a + b
- B. Hasil = 53
- C. Hasil = ${a + b}
- D. Hasil = 8

**10.** Perhatikan kode berikut.

```dart
int nilai = 50;

if (nilai >= 60) {
  print('Lulus');
} else {
  print('Tidak lulus');
}
```

Hasil yang ditampilkan adalah …

- A. Tidak lulus
- B. Lulus
- C. Lulus dan Tidak lulus
- D. Tidak ada hasil, program error

**11.** Dengan urutan pemeriksaan nilai 80 ke atas predikat A, 70 ke atas predikat B, 60 ke atas predikat C, dan di bawah 60 predikat D, nilai `75` pada pola `if - else if - else` menghasilkan …

- A. Predikat A
- B. Predikat D
- C. Predikat B
- D. Predikat C

**12.** Pada `switch`, fungsi `break` di akhir setiap `case` adalah …

- A. Mengulang `switch` dari awal
- B. Berhenti setelah pilihan tersebut selesai dijalankan
- C. Menghapus nilai variabel yang diperiksa
- D. Menjalankan semua `case` berikutnya

**13.** Perhatikan kode berikut.

```dart
for (int i = 1; i <= 3; i++) {
  print(i);
}
```

Hasil yang ditampilkan adalah …

- A. 1, 2, 3, 4
- B. 0, 1, 2
- C. 3, 2, 1
- D. 1, 2, 3

**14.** Perhatikan kode berikut.

```dart
String cekStatus(int nilai) {
  if (nilai >= 60) {
    return 'Lulus';
  } else {
    return 'Tidak lulus';
  }
}

void main() {
  print(cekStatus(75));
}
```

Hasil yang ditampilkan adalah …

- A. Lulus
- B. Tidak lulus
- C. 75
- D. cekStatus

**15.** Class pada Dart adalah …

- A. Hasil jadi yang sudah berisi data tertentu
- B. Nama lain untuk perulangan
- C. Cetakan yang menentukan data apa saja yang akan disimpan
- D. Perintah untuk menampilkan data ke layar

**16.** Perhatikan kode berikut.

```dart
Mahasiswa mhs1 = Mahasiswa();
mhs1.nama = 'Budi Santoso';
```

Arti baris `mhs1.nama = 'Budi Santoso';` adalah …

- A. Membuat class baru bernama `nama`
- B. Mengisi property `nama` milik objek `mhs1`
- C. Menghapus objek `mhs1`
- D. Memanggil method `nama`

**17.** Method di dalam class adalah …

- A. Variabel yang menyimpan teks
- B. Indeks untuk mengambil data List
- C. Constructor untuk membuat objek
- D. Function yang ditulis di dalam class

**18.** Perhatikan kode berikut.

```dart
class Mahasiswa {
  String nama;
  double ipk;

  Mahasiswa(this.nama, this.ipk);
}
```

Arti `this.nama` pada constructor tersebut adalah …

- A. Property `nama` milik class ini
- B. Variabel baru di luar class
- C. Perintah untuk menampilkan `nama`
- D. Nama function yang dipanggil

**19.** Perhatikan kode berikut.

```dart
List<String> daftarNama = ['Budi', 'Siti', 'Andi'];
print(daftarNama[1]);
```

Hasil yang ditampilkan adalah …

- A. Budi
- B. Andi
- C. Siti
- D. 1

**20.** Perhatikan kode berikut.

```dart
Map<String, dynamic> barang = {
  'nama': 'Buku Tulis',
  'harga': 5000,
};
```

Cara mengambil harga barang dari Map tersebut adalah …

- A. `barang[1]`
- B. `barang['harga']`
- C. `barang.harga()`
- D. `barang['5000']`

---

## Bagian B — Uraian singkat (20 nilai)

Jawab dengan kalimat sendiri, singkat dan jelas. Setiap soal bernilai 4.

**B1.** Jelaskan perbedaan Flutter dan Dart dengan bahasamu sendiri, lalu sebutkan satu kegunaan hot reload.

**B2.** Jelaskan perbedaan `var`, `final`, dan `const`. Kapan nilai dari masing-masing masih bisa diubah?

**B3.** Jelaskan perbedaan perulangan `for` dan `while`. Kapan sebaiknya memakai `for`, dan kapan sebaiknya memakai `while`?

**B4.** Jelaskan perbedaan class dan objek dengan bahasamu sendiri. Sebutkan juga perbedaan property dan method di dalam class.

**B5.** Jelaskan perbedaan List dan Map. Tuliskan satu contoh cara mengambil data dari List dan satu contoh cara mengambil data dari Map.

## Bagian C — Praktik menulis kode (20 nilai)

Kerjakan di DartPad atau di file `main.dart`, lalu salin kodemu ke lembar jawaban.

**C1.** Buat program daftar data barang dengan ketentuan berikut:

1. Buat class `Barang` dengan property `nama` bertipe `String`, `harga` bertipe `int`, dan `stok` bertipe `int`.
2. Buat constructor `Barang(this.nama, this.harga, this.stok);`
3. Buat method `void tampilkanData()` di dalam class yang menampilkan nama, harga, dan stok barang.
4. Di dalam `main()`, buat `List<Barang>` berisi 3 barang buatanmu sendiri.
5. Tampilkan semua barang dengan perulangan `for` dan method `tampilkanData()`.
6. Tambahkan 1 barang baru dengan `add()`, lalu tampilkan jumlah barang terakhir dengan `length`.

Contoh bentuk hasil yang diharapkan:

```text
Nama : Buku Tulis
Harga: Rp5000
Stok : 20
---
Nama : Pensil
Harga: Rp3000
Stok : 15
---
```

Nama barang, harga, dan stok boleh berbeda dari contoh, asalkan ketentuannya terpenuhi.

---

## Kunci jawaban dan pedoman penilaian — khusus dosen

Bagian ini tidak dibagikan kepada mahasiswa sebelum kuis selesai dikerjakan.

### Kunci Bagian A — Pilihan ganda

| No. | Jawaban | Pembahasan singkat |
| ---: | --- | --- |
| 1 | B | Flutter adalah toolkit dari Google untuk membangun aplikasi dari satu basis kode. |
| 2 | A | Kode Flutter ditulis dengan bahasa Dart. |
| 3 | C | Hot reload menampilkan perubahan kode tanpa menjalankan ulang aplikasi dari awal. |
| 4 | B | NIM hanya dibaca sebagai teks dan tidak pernah dihitung. |
| 5 | D | Nilai desimal seperti 3,75 dalam Dart ditulis 3.75 dan disimpan sebagai `double`. |
| 6 | A | Nilai `bool` hanya `true` atau `false`, tanpa tanda kutip. |
| 7 | C | Nilai `final` diisi satu kali dan tidak bisa diubah setelah diisi. |
| 8 | B | Operator `%` adalah sisa bagi, 5 dibagi 2 bersisa 1. |
| 9 | D | `${a + b}` menghitung 5 + 3 terlebih dahulu, hasilnya 8. |
| 10 | A | Nilai 50 di bawah 60, jadi bagian `else` yang dijalankan. |
| 11 | C | Nilai 75 tidak mencapai 80, tetapi mencapai 70, jadi predikat B. |
| 12 | B | `break` menghentikan `switch` setelah `case` yang cocok selesai. |
| 13 | D | `for` mulai dari 1, berhenti setelah melewati 3, dan naik 1 setiap putaran. |
| 14 | A | Nilai 75 memenuhi syarat 60 atau lebih, jadi function mengembalikan `Lulus`. |
| 15 | C | Class adalah cetakan, objek adalah hasil yang dibuat dari cetakan itu. |
| 16 | B | Tanda titik dipakai untuk mengisi property milik sebuah objek. |
| 17 | D | Method adalah function yang ditulis di dalam class. |
| 18 | A | `this.` menunjuk property milik class itu sendiri. |
| 19 | C | Indeks List dimulai dari 0, jadi indeks 1 adalah data kedua, yaitu Siti. |
| 20 | B | Data Map diambil dengan key-nya, dalam hal ini key `harga`. |

Nilai Bagian A = jumlah jawaban benar × 3, nilai maksimum 60.

### Pedoman jawaban Bagian B — Uraian singkat

Jawaban tidak harus sama persis dengan pedoman ini. Beri nilai penuh jika maksudnya benar, walaupun kalimatnya berbeda.

| No. | Inti jawaban yang diharapkan |
| --- | --- |
| B1 | Flutter adalah toolkit untuk membuat aplikasinya, Dart adalah bahasa pemrogramannya. Hot reload dipakai untuk melihat hasil perubahan kode tanpa menjalankan ulang aplikasi dari awal. |
| B2 | `var` tipenya ditebak dari nilai pertama dan nilainya masih bisa diubah selama tipenya sama. `final` diisi satu kali lalu tidak bisa diubah. `const` nilainya tetap sejak awal program dan tidak bisa diubah. |
| B3 | `for` dipakai jika jumlah perulangannya sudah diketahui. `while` dipakai jika perulangan bergantung pada kondisi dan jumlahnya belum diketahui. Pada keduanya, nilai penghitung harus berubah agar perulangan bisa berhenti. |
| B4 | Class adalah cetakannya, objek adalah hasil yang dibuat dari cetakan itu dan sudah berisi data. Property adalah variabel di dalam class, method adalah function di dalam class. |
| B5 | List menyimpan banyak data sejenis dan diambil dengan indeks angka yang dimulai dari 0, contoh `daftarNama[0]`. Map menyimpan pasangan key dan value dan diambil dengan key-nya, contoh `barang['nama']`. |

Nilai setiap soal B: 4 jika lengkap dan benar, 2 jika sebagian benar, 0 jika salah atau kosong. Nilai maksimum Bagian B adalah 20.

### Rubrik Bagian C — Praktik menulis kode

| Aspek yang dinilai | Nilai |
| --- | ---: |
| Class `Barang` dengan property `nama`, `harga`, dan `stok` bertipe benar | 5 |
| Constructor `Barang(this.nama, this.harga, this.stok);` ditulis dengan benar | 4 |
| Method `tampilkanData()` menampilkan nama, harga, dan stok | 4 |
| `List<Barang>` berisi 3 barang dan ditampilkan dengan perulangan `for` | 5 |
| Barang baru ditambah dengan `add()` dan jumlah terakhir ditampilkan dengan `length` | 2 |
| **Total Bagian C** | **20** |

Program yang masih error tetapi struktur class, constructor, dan List-nya sudah benar tetap diberi nilai sesuai aspek yang terpenuhi pada tabel di atas.

### Menghitung nilai akhir

Nilai akhir = nilai Bagian A + nilai Bagian B + nilai Bagian C, dengan nilai maksimum 100.

Hasil kuis dipakai untuk melihat bagian Dasar Dart yang perlu diulang sebelum UTS praktik pada Pertemuan 8, terutama jika banyak mahasiswa salah pada kelompok soal yang sama, misalnya soal constructor atau soal List.

## Referensi pendamping

- Silabus Pemrograman Mobile — Pertemuan 1–4 dan Pertemuan 8 untuk UTS praktik.
- Bahan Ajar Pertemuan 2 — Dasar Dart: variabel dan tipe data.
- Bahan Ajar Pertemuan 3 — Dasar Dart: kondisi dan perulangan.
- Bahan Ajar Pertemuan 4 — Dasar Dart: class dan objek.
