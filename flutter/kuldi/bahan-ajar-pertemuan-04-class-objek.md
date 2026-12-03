# Bahan Ajar Pertemuan 4 — Dasar Dart: Class dan Objek

## Identitas pertemuan

| Komponen | Keterangan |
| --- | --- |
| Mata kuliah | Pemrograman Mobile |
| Bobot | 4 SKS |
| Pertemuan | 4 dari 14 pertemuan |
| Topik | Dasar Dart — class dan objek |
| Pertemuan sebelumnya | Pertemuan 3 — Dasar Dart: kondisi dan perulangan |
| Praktik | Membuat class dan List data barang |

## Tujuan pembelajaran

Setelah mengikuti pertemuan ini, mahasiswa mampu:

1. Menjelaskan apa itu class dan objek dengan bahasa sendiri.
2. Membuat class sederhana dengan property di dalamnya.
3. Membuat objek dari class dan mengisi nilai propertynya.
4. Membuat dan memanggil method di dalam class.
5. Menggunakan constructor untuk mengisi property saat objek dibuat.
6. Menggunakan List dan Map sederhana, serta membuat List dari objek.

## Cara menggunakan bahan ajar ini

Baca materi dari atas ke bawah, lalu coba setiap contoh kode. Semua contoh bisa dicoba tanpa instal aplikasi tambahan:

- Buka **DartPad** di browser, hapus isi editornya, lalu salin contoh kode ke dalamnya dan tekan **Run**.
- Atau buat file Dart baru di project console, misalnya `main.dart`, lalu jalankan file tersebut.

Tidak perlu membuat tampilan Flutter dulu. Pada pertemuan ini kita masih belajar dasar bahasa Dart, melanjutkan variabel, kondisi, perulangan, dan *function* dari pertemuan sebelumnya.

---

## 1. Apa itu class dan objek?

Class adalah cetakan untuk membuat data. Objek adalah hasil yang dibuat dari cetakan itu.

Bayangkan cetakan kue:

- Cetakannya hanya ada satu, bentuknya sudah ditentukan.
- Dari satu cetakan, kita bisa membuat banyak kue.
- Setiap kue bentuknya sama, tetapi isinya bisa berbeda, misalnya satu rasa cokelat dan satu rasa keju.

Di dalam program, polanya sama:

- **Class** adalah cetakannya. Class menentukan data apa saja yang akan disimpan.
- **Objek** adalah hasil cetakannya. Satu class bisa dibuat menjadi banyak objek, dan setiap objek memiliki nilai data yang berbeda.

Contoh dalam data mahasiswa:

- Class `Mahasiswa` adalah cetakan yang menentukan bahwa setiap mahasiswa memiliki `nama`, `nim`, dan `ipk`.
- Objek pertama bisa berisi data Budi, objek kedua berisi data Siti, dan seterusnya. Cetakannya sama, isinya berbeda.

Tanpa class, data satu mahasiswa ditulis sebagai variabel yang terpisah-pisah. Dengan class, data yang saling berhubungan dikumpulkan menjadi satu, sehingga lebih rapi dan mudah dipakai lagi, terutama jika datanya banyak.

## 2. Membuat class sederhana

Class ditulis dengan kata kunci `class`, diikuti nama class, lalu tanda kurung kurawal `{ }`.

```dart
class Mahasiswa {
  String nama = '';
  String nim = '';
  double ipk = 0.0;
}
```

Penjelasan:

- Nama class diawali huruf besar, contoh: `Mahasiswa`, `Barang`, `Produk`. Jika terdiri dari dua kata, setiap kata diawali huruf besar, contoh: `DataMahasiswa`.
- Variabel di dalam class disebut **property**. Pada contoh di atas, propertynya adalah `nama`, `nim`, dan `ipk`.
- Property ditulis sama seperti variabel pada Pertemuan 2: tipe data, nama, lalu nilai awal.
- Class hanya berisi cetakan. Class belum berisi data mahasiswa tertentu, jadi pada tahap ini belum ada nama Budi atau Siti di dalamnya.

Perhatikan perbedaan penulisannya:

| Bagian | Ditulis di | Contoh |
| --- | --- | --- |
| Class | Di luar `main()` | `class Mahasiswa { ... }` |
| Objek | Di dalam `main()` | `Mahasiswa mhs1 = Mahasiswa();` |
| Property | Di dalam class | `String nama = '';` |

Class ditulis satu kali, lalu dipakai berulang kali untuk membuat banyak objek.

## 3. Membuat objek dari class

Objek dibuat di dalam `void main()` dengan menulis nama class-nya.

```dart
class Mahasiswa {
  String nama = '';
  String nim = '';
  double ipk = 0.0;
}

void main() {
  Mahasiswa mhs1 = Mahasiswa();

  mhs1.nama = 'Budi Santoso';
  mhs1.nim = '2201010001';
  mhs1.ipk = 3.75;

  print('Nama: ${mhs1.nama}');
  print('NIM : ${mhs1.nim}');
  print('IPK : ${mhs1.ipk}');
}
```

Hasilnya:

```text
Nama: Budi Santoso
NIM : 2201010001
IPK : 3.75
```

Penjelasan:

- `Mahasiswa mhs1 = Mahasiswa();` artinya membuat objek baru bernama `mhs1` dari class `Mahasiswa`.
- Tanda titik `.` dipakai untuk mengisi dan membaca property, contoh: `mhs1.nama`.
- `mhs1.nama = 'Budi Santoso';` artinya mengisi property `nama` milik objek `mhs1`.
- Satu class bisa dibuat menjadi banyak objek:

```dart
class Mahasiswa {
  String nama = '';
  String nim = '';
  double ipk = 0.0;
}

void main() {
  Mahasiswa mhs1 = Mahasiswa();
  mhs1.nama = 'Budi Santoso';
  mhs1.ipk = 3.75;

  Mahasiswa mhs2 = Mahasiswa();
  mhs2.nama = 'Siti Rahayu';
  mhs2.ipk = 3.50;

  print('${mhs1.nama} - ${mhs1.ipk}');
  print('${mhs2.nama} - ${mhs2.ipk}');
}
```

Hasilnya:

```text
Budi Santoso - 3.75
Siti Rahayu - 3.5
```

Kedua objek berasal dari cetakan yang sama, tetapi nilai propertynya berbeda dan tidak saling mengganggu.

## 4. Method di dalam class

Method adalah *function* yang ditulis di dalam class. Cara menulisnya sama seperti *function* pada Pertemuan 3, hanya tempatnya saja yang berada di dalam class.

Method dipakai untuk menjalankan perintah yang berhubungan dengan objek itu sendiri, misalnya menampilkan data objek tersebut.

```dart
class Mahasiswa {
  String nama = '';
  String nim = '';
  double ipk = 0.0;

  void tampilkanData() {
    print('Nama: $nama');
    print('NIM : $nim');
    print('IPK : $ipk');
  }
}

void main() {
  Mahasiswa mhs1 = Mahasiswa();
  mhs1.nama = 'Budi Santoso';
  mhs1.nim = '2201010001';
  mhs1.ipk = 3.75;

  mhs1.tampilkanData();
}
```

Hasilnya:

```text
Nama: Budi Santoso
NIM : 2201010001
IPK : 3.75
```

Penjelasan:

- `tampilkanData()` adalah method. Di dalamnya, nama property bisa ditulis langsung, misalnya `$nama`, tanpa perlu menulis `mhs1.` lagi, karena method sudah berada di dalam objek yang sama.
- Method dipanggil dengan tanda titik, sama seperti property: `mhs1.tampilkanData();`.
- Dengan method, perintah menampilkan data cukup ditulis satu kali di dalam class. Jika ada 10 objek, method yang sama bisa dipanggil 10 kali tanpa menulis ulang perintah `print()`.

Method juga bisa mengembalikan nilai dengan `return`, sama seperti *function* pada Pertemuan 3:

```dart
class Mahasiswa {
  String nama = '';
  double ipk = 0.0;

  String cekStatus() {
    if (ipk >= 3.5) {
      return 'IPK tinggi';
    } else {
      return 'IPK biasa';
    }
  }
}

void main() {
  Mahasiswa mhs1 = Mahasiswa();
  mhs1.nama = 'Budi Santoso';
  mhs1.ipk = 3.75;

  print('${mhs1.nama}: ${mhs1.cekStatus()}');
}
```

Hasilnya:

```text
Budi Santoso: IPK tinggi
```

## 5. Constructor

Pada contoh sebelumnya, property diisi satu per satu setelah objek dibuat. Cara itu benar, tetapi barisnya menjadi panjang jika propertynya banyak.

Constructor adalah cara mengisi property langsung pada saat objek dibuat. Constructor adalah method khusus yang namanya sama persis dengan nama class.

```dart
class Mahasiswa {
  String nama;
  String nim;
  double ipk;

  Mahasiswa(this.nama, this.nim, this.ipk);
}

void main() {
  Mahasiswa mhs1 = Mahasiswa('Budi Santoso', '2201010001', 3.75);

  print('Nama: ${mhs1.nama}');
  print('NIM : ${mhs1.nim}');
  print('IPK : ${mhs1.ipk}');
}
```

Hasilnya:

```text
Nama: Budi Santoso
NIM : 2201010001
IPK : 3.75
```

Penjelasan:

- `Mahasiswa(this.nama, this.nim, this.ipk);` adalah constructor. Kata `this.` artinya property milik class ini.
- Urutan nilai saat membuat objek harus sama dengan urutan pada constructor: pertama `nama`, kedua `nim`, ketiga `ipk`.
- Karena sudah memakai constructor, property tidak perlu diberi nilai awal seperti `= ''` atau `= 0.0`.
- Kode menjadi lebih singkat: objek dibuat dan langsung terisi dalam satu baris.

Perbandingan singkatnya:

| Cara | Kapan dipakai |
| --- | --- |
| Isi property satu per satu | Untuk contoh paling sederhana dan property yang sedikit |
| Constructor | Jika property langsung diisi saat objek dibuat, agar lebih rapi |

Untuk materi selanjutnya, constructor adalah cara yang paling sering dipakai.

## 6. List sederhana

List adalah tempat untuk menyimpan banyak data dalam satu variabel. List ditulis dengan tanda kurung siku `[ ]`.

```dart
void main() {
  List<String> daftarNama = ['Budi', 'Siti', 'Andi'];

  print(daftarNama);
  print(daftarNama[0]);
  print(daftarNama[1]);
  print(daftarNama.length);
}
```

Hasilnya:

```text
[Budi, Siti, Andi]
Budi
Siti
3
```

Penjelasan:

- `List<String>` artinya List yang isinya hanya teks. Jika isinya bilangan bulat, tulis `List<int>`.
- Setiap data di dalam List memiliki nomor urut yang disebut **indeks**. Indeks selalu dimulai dari `0`, bukan dari `1`. Jadi data pertama indeksnya `0`, data kedua indeksnya `1`, dan seterusnya.
- `daftarNama[0]` artinya mengambil data pada indeks 0.
- `daftarNama.length` artinya jumlah data di dalam List.

Menambah data ke dalam List menggunakan `add()`:

```dart
void main() {
  List<String> daftarNama = ['Budi', 'Siti'];

  daftarNama.add('Andi');

  print(daftarNama);
}
```

Hasilnya:

```text
[Budi, Siti, Andi]
```

List juga bisa ditampilkan satu per satu dengan perulangan `for` dari Pertemuan 3:

```dart
void main() {
  List<String> daftarNama = ['Budi', 'Siti', 'Andi'];

  for (int i = 0; i < daftarNama.length; i++) {
    print('${i + 1}. ${daftarNama[i]}');
  }
}
```

Hasilnya:

```text
1. Budi
2. Siti
3. Andi
```

Di dalam perulangan ditulis `i + 1` hanya untuk nomor tampilan, supaya di layar mulai dari 1. Indeks List-nya sendiri tetap mulai dari 0.

## 7. Map sederhana

Map adalah tempat untuk menyimpan data dalam pasangan **key** dan **value**. Key adalah kuncinya, value adalah nilainya. Map ditulis dengan tanda kurung kurawal `{ }`.

```dart
void main() {
  Map<String, dynamic> barang = {
    'nama': 'Buku Tulis',
    'harga': 5000,
    'stok': 20,
  };

  print(barang['nama']);
  print(barang['harga']);
  print(barang['stok']);
}
```

Hasilnya:

```text
Buku Tulis
5000
20
```

Penjelasan:

- `'nama'`, `'harga'`, dan `'stok'` adalah key. Key ditulis sebagai teks.
- `'Buku Tulis'`, `5000`, dan `20` adalah value dari masing-masing key.
- `Map<String, dynamic>` artinya key-nya bertipe `String`, sedangkan value-nya boleh bermacam-macam tipe data. Kata `dynamic` dipakai karena pada contoh ini value-nya ada yang teks dan ada yang angka.
- Data diambil dengan menulis key-nya: `barang['harga']` artinya ambil value dari key `harga`.

Perbedaan List dan Map yang paling sederhana untuk diingat:

| Hal | List | Map |
| --- | --- | --- |
| Bentuk | `[ ]` kurung siku | `{ }` kurung kurawal |
| Cara mengambil data | Dengan indeks angka, mulai dari 0 | Dengan key berupa teks |
| Contoh pengambilan | `daftarNama[0]` | `barang['nama']` |
| Cocok untuk | Daftar banyak data sejenis | Satu data dengan bagian-bagian bernama |

Map cocok untuk satu data yang sederhana. Jika datanya banyak dan bentuknya sama, class dan List dari objek pada bagian berikutnya lebih rapi dan akan dipakai untuk CRUD nanti.

## 8. List dari objek

List dan class bisa digabungkan: List yang isinya adalah objek. Inilah pola yang paling penting pada pertemuan ini, karena pola ini yang akan dipakai untuk menampilkan daftar data dan membuat CRUD sederhana pada pertemuan berikutnya.

```dart
class Barang {
  String nama;
  int harga;
  int stok;

  Barang(this.nama, this.harga, this.stok);
}

void main() {
  List<Barang> daftarBarang = [
    Barang('Buku Tulis', 5000, 20),
    Barang('Pensil', 3000, 15),
    Barang('Penghapus', 2000, 10),
  ];

  print(daftarBarang[0].nama);
  print(daftarBarang[1].harga);
  print(daftarBarang.length);
}
```

Hasilnya:

```text
Buku Tulis
3000
3
```

Penjelasan:

- `List<Barang>` artinya List yang isinya objek dari class `Barang`.
- Setiap `Barang('Buku Tulis', 5000, 20)` adalah satu objek yang dibuat dengan constructor.
- `daftarBarang[0]` mengambil objek pertama, lalu `.nama` mengambil property `nama` dari objek tersebut. Jadi `daftarBarang[0].nama` artinya nama dari barang pertama.
- Cara membacanya selalu dari kiri ke kanan: ambil objeknya dulu dengan indeks, baru ambil propertynya dengan tanda titik.

Untuk menampilkan semua objek di dalam List, gabungkan List dengan perulangan `for` dan method:

```dart
class Barang {
  String nama;
  int harga;
  int stok;

  Barang(this.nama, this.harga, this.stok);

  void tampilkanData() {
    print('Nama : $nama');
    print('Harga: Rp$harga');
    print('Stok : $stok');
    print('---');
  }
}

void main() {
  List<Barang> daftarBarang = [
    Barang('Buku Tulis', 5000, 20),
    Barang('Pensil', 3000, 15),
  ];

  for (int i = 0; i < daftarBarang.length; i++) {
    daftarBarang[i].tampilkanData();
  }
}
```

Hasilnya:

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

Dengan pola ini, menambah data baru cukup dengan menambahkan satu baris `Barang(...)` baru di dalam List. Perintah menampilkannya tidak perlu diubah.

## 9. Contoh program lengkap: daftar data barang

Program berikut menggabungkan semua materi pertemuan ini: class, property, constructor, method, dan List dari objek.

Salin seluruh kode ini ke DartPad atau ke file `main.dart`, lalu jalankan.

```dart
class Barang {
  String nama;
  int harga;
  int stok;

  Barang(this.nama, this.harga, this.stok);

  void tampilkanData() {
    print('Nama : $nama');
    print('Harga: Rp$harga');
    print('Stok : $stok');
    print('---');
  }
}

void main() {
  List<Barang> daftarBarang = [
    Barang('Buku Tulis', 5000, 20),
    Barang('Pensil', 3000, 15),
    Barang('Penghapus', 2000, 10),
    Barang('Penggaris', 4000, 8),
  ];

  print('=== Daftar Data Barang ===');
  print('Jumlah barang: ${daftarBarang.length}');
  print('---');

  for (int i = 0; i < daftarBarang.length; i++) {
    daftarBarang[i].tampilkanData();
  }

  // Menambah satu barang baru ke dalam List
  daftarBarang.add(Barang('Spidol', 7000, 12));

  print('Setelah ditambah 1 barang:');
  print('Jumlah barang: ${daftarBarang.length}');
  print('Barang terakhir: ${daftarBarang[daftarBarang.length - 1].nama}');
}
```

### Hasil yang ditampilkan

```text
=== Daftar Data Barang ===
Jumlah barang: 4
---
Nama : Buku Tulis
Harga: Rp5000
Stok : 20
---
Nama : Pensil
Harga: Rp3000
Stok : 15
---
Nama : Penghapus
Harga: Rp2000
Stok : 10
---
Nama : Penggaris
Harga: Rp4000
Stok : 8
---
Setelah ditambah 1 barang:
Jumlah barang: 5
Barang terakhir: Spidol
```

### Penjelasan singkat program

- Class `Barang` adalah cetakannya. Propertynya adalah `nama` bertipe `String`, serta `harga` dan `stok` bertipe `int`.
- `Barang(this.nama, this.harga, this.stok);` adalah constructor, sehingga setiap barang langsung terisi saat dibuat.
- Method `tampilkanData()` menampilkan satu barang. Method ini ditulis satu kali di dalam class, lalu dipanggil untuk setiap barang.
- `List<Barang> daftarBarang` menyimpan 4 objek barang sekaligus dalam satu variabel.
- Perulangan `for` menampilkan semua barang satu per satu dengan `daftarBarang[i].tampilkanData();`.
- `daftarBarang.add(...)` menambah satu objek baru ke akhir List. Inilah dasar dari fitur tambah data (Create) yang akan dipelajari pada materi CRUD.
- `daftarBarang.length - 1` adalah indeks terakhir di dalam List, karena indeks dimulai dari 0.

Coba tambahkan satu baris `Barang(...)` baru dengan nama barang milikmu sendiri di dalam List, lalu jalankan lagi. Perhatikan jumlah barang dan daftar yang ditampilkan ikut bertambah tanpa mengubah perintah tampilnya.

## Ringkasan

- Class adalah cetakan untuk membuat data, dan objek adalah hasil yang dibuat dari cetakan itu. Satu class bisa dibuat menjadi banyak objek dengan nilai yang berbeda.
- Property adalah variabel di dalam class, dan method adalah *function* di dalam class.
- Constructor mengisi property langsung saat objek dibuat, ditulis dengan pola `NamaClass(this.property1, this.property2);`.
- List menyimpan banyak data dalam satu variabel dengan tanda `[ ]`, diambil dengan indeks yang dimulai dari 0, dan jumlahnya dibaca dengan `length`.
- Map menyimpan data dalam pasangan key dan value dengan tanda `{ }`, diambil dengan key-nya, contoh: `barang['nama']`.
- `List<Barang>` adalah List yang berisi objek. Pola class + List inilah yang akan dipakai untuk menampilkan daftar data dan membuat CRUD sederhana.

## Latihan mandiri

Kerjakan sendiri tanpa melihat contoh di atas, lalu jalankan di DartPad.

1. Buat class `Mahasiswa` dengan property `nama` bertipe `String`, `nim` bertipe `String`, dan `ipk` bertipe `double`, tanpa constructor. Buat satu objek di `main()`, isi propertynya satu per satu, lalu tampilkan dengan `print()`.
2. Tambahkan constructor pada class `Mahasiswa` nomor 1 menjadi `Mahasiswa(this.nama, this.nim, this.ipk);`, lalu buat dua objek mahasiswa yang berbeda dengan constructor tersebut dan tampilkan keduanya.
3. Tambahkan method `void tampilkanData()` di dalam class `Mahasiswa` yang menampilkan nama, NIM, dan IPK, lalu panggil method itu dari kedua objek pada nomor 2.
4. Buat `List<String>` berisi 4 nama mata kuliah, tampilkan data pada indeks 0 dan indeks terakhir, tampilkan jumlah datanya dengan `length`, lalu tambahkan satu mata kuliah baru dengan `add()` dan tampilkan lagi seluruh List-nya.
5. Buat class `Barang` dengan constructor seperti pada contoh program lengkap, lalu buat `List<Barang>` berisi 3 barang buatanmu sendiri dan tampilkan semua barang itu dengan perulangan `for` dan method `tampilkanData()`.

Simpan hasil latihanmu. Pola class dan List data seperti ini akan dipakai lagi pada pertemuan berikutnya saat mulai membangun tampilan daftar data di Flutter.

## Referensi pendamping

- Silabus Pemrograman Mobile — Pertemuan 4: Dasar Dart, class dan objek, dengan praktik membuat class dan List data barang.
- Playlist **Tutorial Flutter Bahasa Indonesia** — Kuldii Project (YouTube), video materi dasar Dart sesuai urutan pertemuan.
