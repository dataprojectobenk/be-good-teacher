# Bahan Ajar Pertemuan 6 — Widget Dasar dan Layout

## Identitas pertemuan

| Komponen | Keterangan |
| --- | --- |
| Mata kuliah | Pemrograman Mobile |
| Bobot | 4 SKS |
| Pertemuan | 6 dari 14 pertemuan |
| Topik | Widget dasar dan layout |
| Pertemuan sebelumnya | Pertemuan 5 — Pengenalan Flutter dan project pertama |
| Praktik | Membuat aplikasi satu halaman profil sederhana dengan judul, teks, dan ikon |

## Tujuan pembelajaran

Setelah mengikuti pertemuan ini, mahasiswa mampu:

1. Menjelaskan susunan widget pada satu halaman Flutter dengan bahasa sendiri.
2. Menggunakan widget `Text` dengan `style` dan widget `Icon` untuk menampilkan tulisan dan ikon.
3. Menggunakan widget `Container` untuk memberi warna latar, jarak dalam, dan ukuran pada isi di dalamnya.
4. Menggunakan widget `Padding` dan `SizedBox` untuk mengatur jarak antarwidget.
5. Menggunakan widget `Column` untuk menyusun widget dari atas ke bawah.
6. Menggunakan widget `Row` untuk menyusun widget dari kiri ke kanan.
7. Menggunakan widget `Center` dan pengaturan posisi sederhana untuk meletakkan isi halaman.
8. Menggabungkan widget dasar dan layout menjadi satu halaman profil sederhana.

## Cara menggunakan bahan ajar ini

Baca materi dari atas ke bawah, lalu ikuti setiap langkah praktiknya secara berurutan.

Pada pertemuan ini kita melanjutkan project Flutter dari Pertemuan 5:

- Buka project Flutter yang sudah dibuat, atau buat project baru dengan perintah `flutter create`.
- Buka file `lib/main.dart` di Visual Studio Code.
- Jalankan aplikasi di emulator Android atau di HP dengan perintah `flutter run`.
- Ubah kode sedikit demi sedikit, simpan, lalu lihat hasilnya berubah dengan hot reload.

Belum ada materi daftar data, tombol yang bisa diklik, login, atau CRUD pada pertemuan ini. Fokusnya hanya satu: menyusun tampilan satu halaman dengan rapi memakai widget dasar dan layout.

> **Cara membaca tampilan hasil akhir:** Setiap contoh kode pada pertemuan ini dilengkapi **Tampilan hasil akhir** berupa gambar layar aplikasi yang sesungguhnya (bukan sketsa ASCII). Gambar itu digambar ulang persis mengikuti kode contohnya — teks, warna, ikon, posisi, dan jaraknya sama dengan yang dihasilkan Flutter. Bandingkan gambar itu dengan hasil di emulator atau HP-mu: susunan, posisi, jarak, dan isinya seharusnya sama, walaupun ukuran layar bisa berbeda.

---

## 1. Mengingat kembali widget

Pada Pertemuan 5 kita sudah belajar bahwa setiap bagian yang terlihat di layar adalah widget, dan aplikasi disusun dari widget-widget yang disusun seperti balok.

Susunan yang sudah dipakai pada Pertemuan 5 adalah:

```text
MaterialApp
  Scaffold
    AppBar
      Text
    Center
      Column
        Text
        Text
```

Pada pertemuan ini susunan itu dipakai lagi, lalu ditambah widget baru:

| Widget | Sudah dipakai di Pertemuan 5? |
| --- | --- |
| `MaterialApp` | Ya |
| `Scaffold` | Ya |
| `AppBar` | Ya |
| `Text` | Ya |
| `Center` | Ya |
| `Column` | Ya, bentuk paling sederhana |
| `Icon` | Belum, baru di pertemuan ini |
| `Container` | Belum, baru di pertemuan ini |
| `Row` | Belum, baru di pertemuan ini |
| `SizedBox` | Belum, baru di pertemuan ini |
| `Padding` | Belum, baru di pertemuan ini |

Cara membaca susunannya tetap sama: widget yang lebih luar membungkus widget di dalamnya. `MaterialApp` membungkus `Scaffold`, `Scaffold` membungkus `AppBar` dan isi halaman, dan isi halaman membungkus widget-widget yang lebih kecil.

Dua kata yang akan sering muncul pada pertemuan ini:

- **Layout** artinya susunan atau tata letak widget di layar: mana yang di atas, mana yang di bawah, dan berapa jaraknya.
- **Child dan children**: `child` artinya satu widget di dalam widget lain, contohnya `Center` yang isinya satu `Text`. `children` artinya banyak widget di dalam satu widget, contohnya `Column` yang isinya beberapa `Text`. Perhatikan bedanya: `child` untuk satu isi, `children` untuk banyak isi.

## 2. Widget dasar: Text dan Icon

### Text

`Text` adalah widget untuk menampilkan tulisan. Widget ini sudah dipakai pada Pertemuan 5, dan pada pertemuan ini tampilannya diatur lebih lengkap dengan `style`.

```dart
const Text(
  'Budi Santoso',
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.blue,
  ),
)
```

**Tampilan hasil akhir:**

![Teks Budi Santoso besar, tebal, dan berwarna biru](images/01-text-bold-blue.png)

Penjelasan:

- `'Budi Santoso'` adalah tulisan yang ditampilkan.
- `fontSize: 24` artinya ukuran huruf 24.
- `fontWeight: FontWeight.bold` artinya huruf dicetak tebal.
- `color: Colors.blue` artinya warna huruf biru. Warna lain yang mudah dicoba: `Colors.red`, `Colors.green`, dan `Colors.black`.
- `style: TextStyle(...)` adalah cara mengatur tampilan teks, sama seperti pada Pertemuan 5.

Jika teksnya panjang, teks bisa diletakkan di tengah dengan `textAlign`:

```dart
const Text(
  'Mahasiswa Informatika yang sedang belajar Flutter',
  textAlign: TextAlign.center,
)
```

**Tampilan hasil akhir:**

![Teks dua baris rata tengah](images/02-text-center.png)

`textAlign: TextAlign.center` artinya tulisan diratakan ke tengah. Pilihan lain yang sederhana adalah `TextAlign.left` untuk rata kiri.

### Icon

`Icon` adalah widget untuk menampilkan ikon, yaitu gambar simbol kecil yang sudah disediakan Flutter. Kita tidak perlu menggambar atau mencari gambar sendiri.

```dart
const Icon(
  Icons.person,
  size: 80,
  color: Colors.blue,
)
```

**Tampilan hasil akhir:**

![Ikon orang besar berwarna biru](images/03-icon-person.png)

Penjelasan:

- `Icons.person` adalah nama ikonnya, gambar orang. Nama ikon selalu diawali kata `Icons.`.
- `size: 80` artinya ukuran ikon 80. Angka yang lebih besar membuat ikon lebih besar.
- `color: Colors.blue` artinya warna ikon biru, ditulis dengan cara yang sama seperti warna pada `Text`.

Beberapa ikon yang sering dipakai dan mudah diingat:

| Ikon | Gambarnya |
| --- | --- |
| `Icons.person` | Orang |
| `Icons.email` | Amplop surat |
| `Icons.phone` | Telepon |
| `Icons.home` | Rumah |
| `Icons.school` | Sekolah |
| `Icons.favorite` | Hati |
| `Icons.star` | Bintang |
| `Icons.settings` | Pengaturan |

Coba ganti `Icons.person` menjadi `Icons.star`, simpan, dan perhatikan ikonnya berubah dengan hot reload.

Perbedaan `Text` dan `Icon` yang paling sederhana: `Text` menampilkan tulisan yang kita ketik sendiri, sedangkan `Icon` menampilkan gambar simbol yang sudah disediakan dan dipilih dengan nama `Icons.`.

## 3. Container: kotak pembungkus

`Container` adalah widget berbentuk kotak yang membungkus satu widget di dalamnya. Kotak ini bisa diberi warna latar, jarak dalam, dan ukuran.

```dart
Container(
  color: Colors.blue,
  padding: const EdgeInsets.all(12),
  child: const Text(
    'Mahasiswa Informatika',
    style: TextStyle(color: Colors.white),
  ),
)
```

Hasilnya adalah tulisan putih di dalam kotak berwarna biru, dengan jarak antara tulisan dan tepi kotak.

**Tampilan hasil akhir:**

![Tulisan putih di dalam kotak biru](images/04-container-blue.png)

Penjelasan:

- `child: ...` artinya isi di dalam kotak, pada contoh ini satu `Text`.
- `color: Colors.blue` artinya warna latar kotak biru.
- `padding: const EdgeInsets.all(12)` artinya jarak di dalam kotak, antara isi dan tepi kotak, sebesar 12 di semua sisi.
- Karena latar kotaknya biru, warna huruf pada `Text` di dalamnya diubah menjadi putih dengan `color: Colors.white`, supaya tulisannya mudah dibaca.

`Container` juga bisa diberi ukuran tetap:

```dart
Container(
  width: 200,
  height: 100,
  color: Colors.green,
  child: const Center(
    child: Text('Kotak Hijau'),
  ),
)
```

**Tampilan hasil akhir:**

![Kotak hijau 200x100 dengan teks Kotak Hijau di tengah](images/05-container-green.png)

- `width: 200` artinya lebar kotak 200.
- `height: 100` artinya tinggi kotak 100.
- Di dalam kotak ada `Center`, supaya teksnya berada di tengah kotak.

Untuk pertemuan ini, cukup ingat tiga pengaturan `Container` yang paling sering dipakai: `color` untuk warna latar, `padding` untuk jarak di dalam, dan `width` serta `height` untuk ukuran. Pengaturan hiasan yang lebih lengkap tidak dipakai dulu.

## 4. Padding dan SizedBox: mengatur jarak

Tampilan yang baik membutuhkan jarak. Jika semua widget ditempel tanpa jarak, tampilannya sesak dan sulit dibaca. Ada dua widget sederhana untuk mengatur jarak.

### Padding

`Padding` adalah widget untuk memberi jarak di sekeliling isi di dalamnya.

```dart
const Padding(
  padding: EdgeInsets.all(16),
  child: Text('Teks ini diberi jarak 16 dari tepinya'),
)
```

**Tampilan hasil akhir:**

![Teks dengan jarak 16 di sekelilingnya](images/06-padding-16.png)

Penjelasan:

- `EdgeInsets.all(16)` artinya jarak 16 di semua sisi: atas, bawah, kiri, dan kanan.
- `child: ...` adalah isi yang diberi jarak, pada contoh ini satu `Text`.

Jarak juga bisa diatur hanya pada sisi tertentu:

| Penulisan | Artinya |
| --- | --- |
| `EdgeInsets.all(16)` | Jarak 16 di semua sisi |
| `EdgeInsets.only(top: 20)` | Jarak 20 hanya di sisi atas |
| `EdgeInsets.symmetric(horizontal: 16)` | Jarak 16 di sisi kiri dan kanan |
| `EdgeInsets.symmetric(vertical: 8)` | Jarak 8 di sisi atas dan bawah |

Pada `Container` di bagian sebelumnya, `padding` ditulis sebagai pengaturan di dalam `Container`. Pada bagian ini, `Padding` adalah widget tersendiri yang bisa membungkus widget apa pun, bukan hanya isi `Container`. Hasilnya sama-sama memberi jarak di dalam.

### SizedBox

`SizedBox` adalah widget kotak kosong yang dipakai untuk memberi jarak antarwidget, terutama di dalam `Column` dan `Row`.

Di dalam `Column`, `SizedBox` memberi jarak dari atas ke bawah:

```dart
const Column(
  children: [
    Text('Baris pertama'),
    SizedBox(height: 16),
    Text('Baris kedua'),
  ],
)
```

**Tampilan hasil akhir:**

![Baris pertama dan Baris kedua dengan jarak 16](images/07-sizedbox-column.png)

`SizedBox(height: 16)` artinya kotak kosong setinggi 16. Tidak ada yang ditampilkan dari kotak itu, yang terlihat hanya jaraknya: baris pertama dan baris kedua menjadi terpisah sejauh 16.

Di dalam `Row`, `SizedBox` memberi jarak dari kiri ke kanan, dan yang diisi adalah lebarnya:

```dart
const Row(
  children: [
    Icon(Icons.email),
    SizedBox(width: 8),
    Text('budi@example.com'),
  ],
)
```

**Tampilan hasil akhir:**

![Ikon amplop dan alamat email dalam satu baris](images/08-row-email.png)

Perbedaan yang perlu diingat:

| Hal | `Padding` | `SizedBox` |
| --- | --- | --- |
| Isinya | Membungkus satu widget | Kosong, tidak ada isi |
| Dipakai untuk | Jarak di sekeliling isi | Jarak antarwidget |
| Pengaturan jarak | `EdgeInsets` | `height` atau `width` |

Cara mudah mengingatnya: pakai `Padding` untuk memberi ruang di sekeliling satu bagian, dan pakai `SizedBox` untuk memisahkan dua widget yang berurutan.

## 5. Column: menyusun dari atas ke bawah

`Column` adalah widget layout untuk menyusun banyak widget dari atas ke bawah. Widget ini sudah dipakai secara sederhana pada Pertemuan 5, dan pada pertemuan ini pengaturannya dipelajari lebih lengkap.

```dart
const Column(
  children: [
    Text('Baris pertama'),
    Text('Baris kedua'),
    Text('Baris ketiga'),
  ],
)
```

**Tampilan hasil akhir:**

![Tiga baris teks dari atas ke bawah](images/09-column-basic.png)

Penjelasan:

- Isi `Column` ditulis di dalam `children: [ ... ]`, dengan tanda kurung siku `[ ]` seperti List pada Pertemuan 4.
- Urutan tampilan mengikuti urutan penulisannya: yang ditulis pertama tampil paling atas.

### Mengatur posisi isi Column

Posisi isi `Column` diatur dengan dua pengaturan:

- `mainAxisAlignment` mengatur posisi dari atas ke bawah, searah susunan `Column`.
- `crossAxisAlignment` mengatur posisi dari kiri ke kanan, melintang dari susunan `Column`.

Contoh meletakkan isi di tengah dari atas ke bawah:

```dart
const Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Text('Teks di tengah'),
  ],
)
```

**Tampilan hasil akhir:**

![Teks di tengah layar dari atas ke bawah](images/10-column-center.png)

Pilihan `mainAxisAlignment` yang sederhana:

| Nilai | Hasilnya |
| --- | --- |
| `MainAxisAlignment.start` | Isi berkumpul di atas |
| `MainAxisAlignment.center` | Isi berkumpul di tengah |
| `MainAxisAlignment.end` | Isi berkumpul di bawah |
| `MainAxisAlignment.spaceBetween` | Isi pertama di atas, isi terakhir di bawah, sisanya dibagi rata |

Pilihan `crossAxisAlignment` yang sederhana:

| Nilai | Hasilnya |
| --- | --- |
| `CrossAxisAlignment.start` | Isi rata kiri |
| `CrossAxisAlignment.center` | Isi di tengah dari kiri ke kanan |
| `CrossAxisAlignment.end` | Isi rata kanan |

Contoh gabungannya, isi di tengah dari atas ke bawah dan rata kiri:

```dart
const Column(
  mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('Nama: Budi Santoso'),
    Text('NIM: 2201010001'),
  ],
)
```

**Tampilan hasil akhir:**

![Nama dan NIM rata kiri, di tengah dari atas ke bawah](images/11-column-center-start.png)

Pada pertemuan ini cukup pakai `center` dan `start` dulu. Pilihan lain boleh dicoba sendiri untuk melihat perbedaannya.

Satu hal yang sering membingungkan: `Column` sendiri memenuhi seluruh tinggi halaman, tetapi isinya berkumpul di atas jika `mainAxisAlignment` tidak diatur. Itulah sebabnya pada Pertemuan 5 `Column` dibungkus dengan `Center`, atau `mainAxisAlignment` diatur menjadi `center`, supaya isinya tampil di tengah layar.

## 6. Row: menyusun dari kiri ke kanan

`Row` adalah pasangan dari `Column`. Jika `Column` menyusun dari atas ke bawah, `Row` menyusun dari kiri ke kanan.

```dart
const Row(
  children: [
    Icon(Icons.email),
    SizedBox(width: 8),
    Text('budi@example.com'),
  ],
)
```

Hasilnya adalah ikon amplop, lalu jarak kecil, lalu teks alamat email, semuanya dalam satu baris dari kiri ke kanan.

**Tampilan hasil akhir:**

![Ikon amplop dan alamat email dalam satu baris](images/08-row-email.png)

Penjelasan:

- Isi `Row` juga ditulis di dalam `children: [ ... ]`, sama seperti `Column`.
- Urutan tampilan mengikuti urutan penulisannya: yang ditulis pertama tampil paling kiri.
- `SizedBox(width: 8)` memberi jarak dari kiri ke kanan antarwidget di dalam `Row`.

Pengaturan posisinya memakai nama yang sama seperti `Column`, tetapi arahnya tertukar:

- Pada `Row`, `mainAxisAlignment` mengatur posisi dari kiri ke kanan, searah susunan `Row`.
- Pada `Row`, `crossAxisAlignment` mengatur posisi dari atas ke bawah, melintang dari susunan `Row`.

Contoh meletakkan isi `Row` di tengah dari kiri ke kanan:

```dart
const Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Icon(Icons.phone),
    SizedBox(width: 8),
    Text('081234567890'),
  ],
)
```

**Tampilan hasil akhir:**

![Ikon telepon dan nomor HP di tengah dari kiri ke kanan](images/12-row-center-phone.png)

Perbandingan `Row` dan `Column`:

| Hal | `Column` | `Row` |
| --- | --- | --- |
| Arah susunan | Atas ke bawah | Kiri ke kanan |
| `mainAxisAlignment` mengatur | Atas ke bawah | Kiri ke kanan |
| Jarak antarwidget dengan | `SizedBox(height: ...)` | `SizedBox(width: ...)` |
| Cocok untuk | Daftar teks, isi halaman | Ikon di samping teks, satu baris isi |

Cara mudah mengingatnya: baca namanya. *Column* artinya kolom, isinya menurun ke bawah. *Row* artinya baris, isinya menyamping ke kanan.

## 7. Center: meletakkan isi di tengah

`Center` adalah widget yang meletakkan satu isi di tengah tempat yang tersedia. Widget ini sudah dipakai pada Pertemuan 5.

```dart
const Center(
  child: Text('Teks ini di tengah layar'),
)
```

**Tampilan hasil akhir:**

![Teks di tengah layar](images/13-center-text.png)

Penjelasan:

- `Center` hanya membungkus satu widget, jadi yang ditulis adalah `child`, bukan `children`.
- Isinya diletakkan di tengah dari atas ke bawah dan dari kiri ke kanan.

`Center` sering membungkus `Column`, supaya seluruh susunan tampil di tengah layar:

```dart
const Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.person, size: 80),
      SizedBox(height: 16),
      Text('Budi Santoso'),
    ],
  ),
)
```

**Tampilan hasil akhir:**

![Ikon orang dan nama Budi Santoso di tengah layar](images/14-center-column.png)

Pada contoh ini ada dua cara meletakkan isi di tengah yang dipakai bersamaan: `Center` membungkus dari luar, dan `mainAxisAlignment: MainAxisAlignment.center` mengatur isi `Column` dari dalam. Untuk contoh sederhana, salah satu saja sebenarnya sudah cukup. Pada program lengkap di bawah, kita memakai `Center` yang membungkus `Column`.

Perlu diperhatikan: `Center` meletakkan isinya di tengah tempat yang tersedia untuk `Center` itu sendiri. Jika `Center` berada di dalam `Column`, tempat yang tersedia hanya sebesar isi `Column` tersebut, jadi hasilnya bisa terlihat tidak di tengah layar. Pada pertemuan ini, letakkan `Center` sedekat mungkin dengan `body` pada `Scaffold`, seperti contoh di atas dan pada program lengkap di bawah, supaya tempatnya adalah seluruh halaman.

## 8. Menggabungkan Row dan Column

Halaman yang sesungguhnya jarang hanya memakai satu `Column` atau satu `Row` saja. Biasanya keduanya digabungkan: `Column` menjadi susunan utama dari atas ke bawah, lalu beberapa isinya adalah `Row` dari kiri ke kanan.

Pola gabungannya seperti ini:

```text
Column
  Icon
  Text (nama)
  Text (NIM)
  Row
    Icon (email)
    Text (alamat email)
  Row
    Icon (telepon)
    Text (nomor telepon)
```

Contoh kodenya:

```dart
const Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Icon(Icons.person, size: 80, color: Colors.blue),
    SizedBox(height: 16),
    Text(
      'Budi Santoso',
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    ),
    Text('NIM 2201010001'),
    SizedBox(height: 16),
    Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.email),
        SizedBox(width: 8),
        Text('budi@example.com'),
      ],
    ),
  ],
)
```

**Tampilan hasil akhir:**

![Ikon orang, nama, NIM, dan baris email](images/15-column-row-combo.png)

Penjelasan:

- `Column` menyusun semuanya dari atas ke bawah: ikon orang, nama, NIM, lalu baris email.
- `Row` di dalam `Column` menyusun ikon email dan teks email dari kiri ke kanan, dalam satu baris.
- `Row` memakai `mainAxisAlignment: MainAxisAlignment.center`, supaya baris emailnya berada di tengah dari kiri ke kanan, sejajar dengan teks lain di atasnya yang juga berada di tengah.
- Setiap jarak diatur dengan `SizedBox`: `height` untuk jarak dari atas ke bawah di dalam `Column`, dan `width` untuk jarak dari kiri ke kanan di dalam `Row`.

Pola ini yang akan dipakai pada program lengkap di bawah: satu halaman profil yang isinya ikon, nama, keterangan di dalam `Container`, dan dua baris kontak yang masing-masing adalah `Row`.

Jika susunan terlihat belum rapi, periksa tiga hal ini satu per satu:

| Gejala | Yang dicek |
| --- | --- |
| Isi berkumpul di atas, bukan di tengah | `mainAxisAlignment` pada `Column` sudah diatur menjadi `center`, atau `Column` sudah dibungkus `Center` |
| Ikon dan teks terlalu rapat | Sudah ada `SizedBox` di antara keduanya, dengan `width` di dalam `Row` atau `height` di dalam `Column` |
| Baris di dalam `Column` menempel ke kiri | `mainAxisAlignment` pada `Row` sudah diatur menjadi `center` |

Ubah satu hal saja, simpan, lalu lihat hasilnya dengan hot reload. Jangan mengubah banyak bagian sekaligus, supaya mudah mengetahui perubahan mana yang memberi hasil yang diinginkan.

## 9. Contoh program lengkap: aplikasi profil sederhana

Program berikut menggabungkan semua materi pertemuan ini: `Text`, `Icon`, `Container`, `Padding`, `SizedBox`, `Column`, `Row`, dan `Center`.

Salin seluruh kode ini ke file `lib/main.dart`, ganti seluruh isinya, lalu jalankan dengan `flutter run`.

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
      title: 'Profil Saya',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Profil Saya'),
        ),
        body: const Padding(
          padding: EdgeInsets.all(16),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.person,
                  size: 80,
                  color: Colors.blue,
                ),
                SizedBox(height: 16),
                Text(
                  'Budi Santoso',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('NIM 2201010001'),
                SizedBox(height: 16),
                Container(
                  color: Colors.blue,
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'Mahasiswa Informatika',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.email),
                    SizedBox(width: 8),
                    Text('budi@example.com'),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.phone),
                    SizedBox(width: 8),
                    Text('081234567890'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

### Hasil yang ditampilkan

Di layar akan tampil:

```text
[ikon orang besar berwarna biru]
Budi Santoso
NIM 2201010001
[Mahasiswa Informatika — tulisan putih di dalam kotak biru]
[ikon amplop]  budi@example.com
[ikon telepon]  081234567890
```

**Tampilan hasil akhir (satu layar penuh):**

![Aplikasi profil lengkap: AppBar Profil Saya, ikon orang biru, nama, NIM, kotak biru, baris email dan telepon](images/16-profile-full.png)

Judul **Profil Saya** tampil di bagian atas pada `AppBar`, dan seluruh isi tampil di tengah layar, dari atas ke bawah. Jika tampilanmu belum seperti gambar di atas, periksa kembali urutan isi `Column`, `SizedBox` di antaranya, dan `mainAxisAlignment: MainAxisAlignment.center` pada kedua `Row`.

### Penjelasan singkat program

- `void main()` menjalankan aplikasi dengan `runApp(const MyApp());`, sama seperti pada Pertemuan 5.
- `MaterialApp` adalah widget paling luar, dan `Scaffold` adalah kerangka halaman dengan `appBar` dan `body`.
- `Padding` dengan `EdgeInsets.all(16)` memberi jarak 16 di sekeliling seluruh isi halaman, supaya isi tidak menempel ke tepi layar.
- `Center` meletakkan isi halaman di tengah, dan `Column` menyusun isinya dari atas ke bawah dengan `mainAxisAlignment: MainAxisAlignment.center`.
- `Icon(Icons.person, size: 80, color: Colors.blue)` menampilkan ikon orang yang besar dan berwarna biru sebagai gambar profil sederhana.
- Dua `Text` menampilkan nama dengan huruf besar dan tebal, serta NIM dengan ukuran biasa.
- `Container` berwarna biru dengan `padding` 12 membungkus teks keterangan, sehingga teks itu tampil seperti label di dalam kotak.
- Dua `Row` menampilkan kontak: masing-masing berisi satu `Icon`, satu `SizedBox(width: 8)` sebagai jarak, dan satu `Text`. Keduanya memakai `mainAxisAlignment: MainAxisAlignment.center` supaya berada di tengah.
- Setiap `SizedBox(height: ...)` di dalam `Column` memberi jarak dari atas ke bawah antarisi.

Coba ubah satu bagian saja, misalnya ganti `Budi Santoso` menjadi namamu sendiri dan `Icons.person` menjadi `Icons.school`, lalu simpan. Perhatikan tampilannya langsung berubah dengan hot reload, tanpa menjalankan ulang aplikasi.

## Ringkasan

- Semua tampilan Flutter disusun dari widget. Widget yang membungkus satu isi memakai `child`, dan widget yang membungkus banyak isi memakai `children`.
- `Text` menampilkan tulisan dengan tampilan yang diatur melalui `style` dan `TextStyle`, sedangkan `Icon` menampilkan gambar simbol siap pakai yang dipilih dengan nama `Icons.`.
- `Container` adalah kotak pembungkus untuk memberi warna latar dengan `color`, jarak di dalam dengan `padding`, dan ukuran dengan `width` serta `height`.
- `Padding` memberi jarak di sekeliling isi dengan `EdgeInsets`, sedangkan `SizedBox` adalah kotak kosong untuk memberi jarak antarwidget dengan `height` di dalam `Column` dan `width` di dalam `Row`.
- `Column` menyusun widget dari atas ke bawah, dan `Row` menyusun widget dari kiri ke kanan. Posisi isinya diatur dengan `mainAxisAlignment` searah susunan dan `crossAxisAlignment` melintang dari susunan.
- `Center` meletakkan satu isi di tengah tempat yang tersedia, dan sering dipakai membungkus `Column` supaya seluruh susunan tampil di tengah layar.
- Halaman profil sederhana dibuat dengan menggabungkan semuanya: `Padding` dan `Center` dari luar, `Column` sebagai susunan utama, dan `Row` untuk baris ikon di samping teks.

## Latihan mandiri

Kerjakan sendiri mengikuti langkah pada bahan ajar ini. Latihan ini membutuhkan waktu sekitar 30–45 menit.

1. Jalankan contoh program lengkap aplikasi profil sederhana, lalu ganti nama, NIM, alamat email, dan nomor telepon di dalamnya menjadi data milikmu sendiri. Ambil tangkapan layar hasilnya sebagai bukti praktik.

   **Hasil akhir yang diharapkan:** Tampilan sama persis dengan program lengkap, hanya datanya yang berubah menjadi datamu sendiri.

   ![Aplikasi profil lengkap dengan data sendiri](images/16-profile-full.png)

2. Ganti ikon profil `Icons.person` menjadi ikon lain dari tabel ikon pada bahan ajar ini, ubah ukurannya menjadi `100`, dan ubah warnanya menjadi warna lain. Tulis dalam 1–2 kalimat perubahan yang kamu lihat di layar.

   **Hasil akhir yang diharapkan:** Ikon di bagian atas halaman berubah bentuk sesuai ikon yang dipilih, terlihat lebih besar dari sebelumnya (ukuran 100, sebelumnya 80), dan warnanya bukan biru lagi. Bagian lain — nama, NIM, kotak keterangan, dan baris kontak — tidak berubah.

3. Tambahkan satu `Row` baru di bawah baris nomor telepon, berisi `Icon(Icons.home)`, `SizedBox(width: 8)`, dan `Text` berisi kota tempat tinggalmu. Pastikan baris baru itu juga berada di tengah, seperti dua baris di atasnya.

   **Hasil akhir yang diharapkan:**

   ![Aplikasi profil dengan baris kota di bawah baris telepon](images/17-profile-home-row.png)

   Baris kota berada tepat di bawah baris telepon, sejajar di tengah, dengan ikon rumah di sebelah kiri teks kota.

4. Ubah warna `Container` menjadi `Colors.green` dan jarak di dalamnya menjadi `EdgeInsets.all(20)`, simpan, lalu ubah lagi jaraknya menjadi `EdgeInsets.all(8)` dan simpan. Tulis dalam 1–2 kalimat perbedaan yang kamu lihat di layar.

   **Hasil akhir yang diharapkan:** Pada percobaan pertama, kotak keterangan berubah menjadi hijau dan terlihat lebih besar / lebih lega karena jarak di dalamnya 20. Pada percobaan kedua, kotak tetap hijau tetapi menyusut dan tulisannya lebih dekat ke tepi kotak karena jaraknya hanya 8. Warna teks di dalam kotak tetap putih.

![Kotak keterangan hijau dengan jarak 20 di dalamnya](images/18-container-green-padding20.png)

Gambar di atas menunjukkan kotak hijau dengan jarak 20. Jika jaraknya diubah menjadi 8, kotaknya menyusut dan tulisannya lebih dekat ke tepi kotak.

5. Jelaskan dengan bahasa sendiri, masing-masing 1–2 kalimat: apa perbedaan `Column` dan `Row`, dan apa perbedaan `Padding` dan `SizedBox`? Sertakan satu contoh pemakaian untuk masing-masing widget.

   **Hasil akhir yang diharapkan:** Jawaban tertulis, bukan tampilan layar. Jawaban yang benar menyebutkan: `Column` menyusun dari atas ke bawah (contoh: nama di atas NIM), `Row` menyusun dari kiri ke kanan (contoh: ikon di samping email), `Padding` memberi jarak di sekeliling satu isi, dan `SizedBox` adalah kotak kosong untuk jarak antarwidget (`height` di `Column`, `width` di `Row`).

Simpan hasil latihanmu beserta tangkapan layar aplikasi profil yang sudah diubah. Cara menyusun tampilan dengan `Row`, `Column`, dan jarak ini akan dipakai lagi pada Pertemuan 7 saat menampilkan daftar data dengan `ListView`.

## Referensi pendamping

- Silabus Pemrograman Mobile — Pertemuan 6: Widget dasar dan layout, dengan praktik aplikasi satu halaman profil sederhana dengan judul, teks, dan ikon.
- Playlist **Tutorial Flutter Bahasa Indonesia** — Kuldii Project (YouTube), video pendamping materi widget dan layout sesuai urutan pertemuan.
- Dokumentasi resmi Flutter, dipakai untuk penjelasan widget `MaterialApp`, `Scaffold`, `AppBar`, `Text`, `Icon`, `Container`, `Row`, `Column`, `SizedBox`, `Padding`, dan `Center`.
- Bahan ajar Pertemuan 5, dipakai sebagai dasar project pertama, struktur `main.dart`, dan hot reload sebelum menyusun layout pada pertemuan ini.
