# Modul 01: Mengenal Dart, Fundamental Pemrograman, & Pengolahan Collections

**Mata Kuliah / Program:** Pemrograman Mobile (Flutter & Dart) — Pertemuan 1 (170 Menit)  
**Fase 1:** Programming Foundation (`Dart Fundamental → Function & OOP → Evaluasi 1`)  
**Continuous Case Study:** `KantinKampus` *(Tahap 1: Dasar Logika & Data Katalog Menu)*

---

## 1. Prasyarat, Jembatan Konsep, & Peta Alur

### Prasyarat Awal
- Mampu mengoperasikan komputer/laptop dan membuka peramban web (*browser*) atau editor teks.
- **Belum pernah menulis kode sebelumnya tetap bisa mengikuti modul ini.** Setiap konsep dibangun perlahan dari nol, dimulai dari mencetak teks ke layar, membuat variabel, berhitung, membandingkan nilai, mengambil keputusan, hingga mengulang perintah.

### Jembatan Konsep: Mengapa Belajar Dart Terlebih Dahulu Sebelum Flutter?
Ketika Anda melihat aplikasi mobile (misalnya aplikasi pesan makanan), yang tampak di layar adalah tombol, gambar, dan daftar harga. Namun di balik layar, aplikasi bekerja menggunakan logika program: menyimpan data nama menu, menghitung total belanja, mengecek apakah uang cukup, atau mengulang tampilan untuk setiap baris menu.

Pada **Flutter**, tampilan aplikasi dan logika di balik layarnya sama-sama ditulis menggunakan bahasa **Dart**. Jika langsung mempelajari kode tampilan Flutter pada hari pertama, pemula sering kewalahan karena harus memahami aturan tampilan layar sekaligus logika bahasa pemrograman secara bersamaan. Karena itu, pada Pertemuan 1 ini kita berfokus membangun fondasi logika Dart murni secara bertahap:

```text
1. Variabel & Tipe Data   --> Menyimpan data (nama, harga, jumlah)
        |
        v
2. Operasi Hitung & Banding --> Mengolah angka & memeriksa kondisi (>, ==, + , *)
        |
        v
3. Percabangan (if/switch)  --> Mengambil keputusan (diskon atau harga normal)
        |
        v
4. Perulangan (for/while)   --> Mengulang perintah tanpa menulis kode berkali-kali
        |
        v
5. Collections (List/Map)   --> Menyimpan banyak data terstruktur (Katalog KantinKampus)
```

### Tujuan Pembelajaran & Peta Kompetensi (*Resource-Aware*)
Setelah menyelesaikan Modul 01, Anda diharapkan mampu:
1. Menjalankan program Dart pertama melalui fungsi utama `void main()`.
2. Membuat variabel dan konstanta (`var`, `final`, `const`) dengan tipe data dasar (`String`, `int`, `double`, `bool`) serta memahami aturan dasar *Null Safety*.
3. Melakukan operasi perhitungan aritmetika, operasi perbandingan, dan operasi logika sederhana.
4. Mengatur alur keputusan dengan percabangan (`if`, `else`, `else if`, `switch`) serta mengulang proses dengan perulangan (`for`, `while`, `for-in`).
5. Menyimpan dan membaca sekumpulan data menggunakan `List`, `Set`, dan `Map` pada studi kasus awal **`KantinKampus`**.

| Tingkat Prioritas | Cakupan Materi Pertemuan 1 |
| :--- | :--- |
| **Core (Wajib Dikuasai)** | `main()`, `print()`, variabel (`String`, `int`, `double`, `bool`), `var`/`final`/`const`, operator aritmetika, operator perbandingan & logika, `if-else`, `switch`, `for`, `while`, `for-in`, `List`, `Set`, `Map`, serta pengenalan *Null Safety* (`?` dan `??`). |
| **Supporting (Penguatan)** | Menggabungkan `List<Map<String, dynamic>>` dengan `for-in` dan `if-else` untuk menyaring menu tersedia dan menghitung total sederhana. |
| **Enrichment (Pengayaan)** | Pengolahan data bercabang multi-kondisi pada studi kasus kasir dan rekap nilai akademik. |
| **Minimum Viable Output** | Program Dart berjalan tanpa error dan mampu menyimpan, menyaring, serta menampilkan daftar menu `KantinKampus`. |

---

## 2. Kamus Sintaks Dasar Dart

> **Aturan Penulisan Dasar:**
> 1. Program Dart selalu dimulai dari dalam blok `void main() { ... }`.
> 2. Setiap perintah (*statement*) **wajib diakhiri titik koma (`;`)**.
> 3. Teks/kata dalam Dart diapit tanda kutip tunggal `'...'` atau ganda `"..."`.
> 4. Baris yang diawali `//` adalah **komentar** (catatan untuk pembaca, tidak dijalankan oleh komputer).

### A. Variabel, Tipe Data, & Konstanta

| Kata Kunci | Arti Sederhana | Contoh Penulisan |
| :--- | :--- | :--- |
| `String` | Menyimpan data berupa teks | `String nama = 'Nasi Goreng';` |
| `int` | Menyimpan bilangan bulat | `int harga = 15000;` |
| `double` | Menyimpan bilangan desimal (pakai titik `.`) | `double diskon = 0.1;` |
| `bool` | Menyimpan nilai benar (`true`) atau salah (`false`) | `bool tersedia = true;` |
| `var` | Tipe data ditebak otomatis dari nilai awal | `var jumlah = 3;` *(otomatis `int`)* |
| `final` | Variabel yang nilainya hanya diisi **satu kali** (tidak bisa diubah lagi) | `final String kantin = 'Kantin MIPA';` |
| `const` | Nilai tetap mutlak sejak kode ditulis | `const double pajak = 0.1;` |
| `Tipe?` | Variabel yang **diizinkan kosong (`null`)** | `String? catatan;` |

### B. Operator Hitung, Perbandingan, & Logika

| Kelompok | Simbol | Fungsi | Contoh & Hasil |
| :--- | :--- | :--- | :--- |
| **Aritmetika** | `+`, `-`, `*`, `/`, `~/`, `%` | Tambah, kurang, kali, bagi desimal, bagi bulat, sisa bagi | `10 + 3` → `13`<br>`10 ~/ 3` → `3`<br>`10 % 3` → `1` |
| **Perbandingan** | `==`, `!=`, `>`, `<`, `>=`, `<=` | Membandingkan dua nilai (hasilnya selalu `bool`: `true`/`false`) | `15000 >= 10000` → `true`<br>`5 == 3` → `false` |
| **Logika** | `&&` (DAN), `\|\|` (ATAU), `!` (TIDAK) | Menggabungkan atau membalik kondisi `true`/`false` | `true && false` → `false`<br>`true \|\| false` → `true` |

### C. Percabangan, Perulangan, & Collections

| Konsep | Bentuk Penulisan | Kegunaan |
| :--- | :--- | :--- |
| **Percabangan** | `if (syarat) { ... } else { ... }`<br>`switch (nilai) { case 1: ... }` | Menjalankan kode tertentu hanya jika syarat terpenuhi. |
| **Perulangan** | `for (int i = 1; i <= 5; i++) { ... }`<br>`while (syarat) { ... }`<br>`for (var x in daftar) { ... }` | Mengulang baris perintah berdasarkan hitungan, kondisi, atau isi daftar. |
| **`List`** | `List<String> menu = ['Soto', 'Bakso'];` | Menyimpan banyak data berurutan (diakses via indeks `0, 1, ...`). |
| **`Set`** | `Set<String> kategori = {'Makanan', 'Minuman'};` | Menyimpan banyak data **unik** (nilai kembar otomatis dihapus). |
| **`Map`** | `Map<String, dynamic> m = {'nama': 'Soto', 'harga': 14000};` | Menyimpan data berpasangan **`kunci: nilai`**. |

---

## 3. Persiapan Lingkungan & Pengenalan Tooling

Pilih salah satu cara berikut untuk mempraktikkan seluruh contoh kode pada modul ini:

### Opsi A: DartPad (Langsung di Browser — Paling Praktis)
1. Buka situs **[https://dartpad.dev](https://dartpad.dev)** melalui Chrome/Edge/Firefox.
2. Pastikan mode di pojok kiri atas atau menu template berada pada **Dart** (bukan Flutter).
3. Hapus kode bawaan, ketik contoh kode dari modul ini, lalu klik tombol **Run** (`Ctrl + Enter`).
4. Lihat hasilnya pada kotak **Console** di sebelah kanan.

### Opsi B: Dart SDK + Visual Studio Code (Offline di Komputer)
1. Pastikan Dart/Flutter sudah terpasang dengan menjalankan perintah berikut di terminal:
   ```bash
   dart --version
   ```
2. Buat folder latihan (misalnya `belajar_dart`), lalu buat berkas baru bernama `latihan_01.dart`.
3. Buka terminal di VS Code (`Ctrl + `` `), lalu jalankan berkas tersebut:
   ```bash
   dart run latihan_01.dart
   ```

---

## 4. Langkah Praktik Bertahap dari Dasar

Ikuti delapan langkah praktik di bawah ini secara berurutan. Setiap langkah hanya fokus pada **satu konsep baru** agar mudah dipahami dan diuji langsung.

---

### Langkah 4.1: Program Pertama & Membuat Variabel
Kita mulai dengan mencetak teks ke layar, lalu menyimpan data ke dalam beberapa tipe variabel dasar.

```dart
// langkah_01_variabel.dart
void main() {
  // 1. Mencetak teks langsung
  print('Selamat belajar bahasa Dart!');

  // 2. Membuat variabel dengan tipe data jelas
  String namaMenu = 'Nasi Goreng';
  int harga = 15000;
  double rating = 4.8;
  bool tersedia = true;

  // 3. Menampilkan isi variabel menggunakan $namaVariabel
  print('Menu     : $namaMenu');
  print('Harga    : Rp$harga');
  print('Rating   : $rating');
  print('Tersedia : $tersedia');
}
```

**Mengenal `var`, `final`, dan `const` secara sederhana:**
- Gunakan **`var`** jika Anda malas menuliskan nama tipe (`String`/`int`), tapi nilainya masih bisa diubah nanti.
- Gunakan **`final`** atau **`const`** jika nilainya **tidak boleh diubah** selama program berjalan.

```dart
// langkah_01b_konstanta.dart
void main() {
  var jumlahBeli = 2; // Dart menebak tipe int
  jumlahBeli = 3;     // Nilai boleh diubah karena pakai var

  final namaKantin = 'KantinKampus'; // Tetap, tidak bisa diubah lagi
  const int minimalOrder = 1;        // Konstanta mutlak

  print('Kantin: $namaKantin');
  print('Jumlah beli: $jumlahBeli (minimal $minimalOrder)');
}
```

---

### Langkah 4.2: Operasi Dasar Perhitungan (Aritmetika)
Sekarang kita gunakan variabel angka untuk melakukan perhitungan matematika sederhana layaknya kalkulator.

```dart
// langkah_02_aritmetika.dart
void main() {
  int harga = 15000;
  int jumlah = 3;
  int uangBayar = 50000;

  // Operasi hitung dasar
  int totalHarga = harga * jumlah;       // Perkalian (*)
  int kembalian = uangBayar - totalHarga; // Pengurangan (-)

  print('Harga satuan : Rp$harga');
  print('Jumlah beli  : $jumlah');
  print('Total bayar  : Rp$totalHarga');
  print('Uang pembeli : Rp$uangBayar');
  print('Kembalian    : Rp$kembalian');

  // Contoh pembagian & sisa bagi (modulus)
  int totalKue = 10;
  int isiPerKotak = 3;
  int jumlahKotakPenuh = totalKue ~/ isiPerKotak; // Pembagian bulat (~/)
  int sisaKue = totalKue % isiPerKotak;           // Sisa bagi (%)

  print('10 kue dibagi 3 per kotak = $jumlahKotakPenuh kotak, sisa $sisaKue kue');
}
```

---

### Langkah 4.3: Operasi Perbandingan & Logika
Operasi perbandingan digunakan untuk menanyakan sesuatu kepada komputer. Jawabannya selalu berupa `true` (benar) atau `false` (salah).

```dart
// langkah_03_perbandingan_logika.dart
void main() {
  int uangPembeli = 20000;
  int totalBelanja = 15000;

  // Perbandingan (menghasilkan true atau false)
  bool apakahUangCukup = uangPembeli >= totalBelanja; // 20000 >= 15000 -> true
  bool apakahUangPas = uangPembeli == totalBelanja;   // 20000 == 15000 -> false

  print('Uang cukup? $apakahUangCukup');
  print('Uang pas?   $apakahUangPas');

  // Logika DAN (&&): Keduanya harus true
  bool stokAda = true;
  bool kantinBuka = true;
  bool bisaPesan = stokAda && kantinBuka;
  print('Bisa pesan? $bisaPesan');

  // Logika ATAU (||): Salah satu true sudah cukup
  bool punyaTunai = false;
  bool punyaQris = true;
  bool bisaBayar = punyaTunai || punyaQris;
  print('Bisa bayar? $bisaBayar');
}
```

---

### Langkah 4.4: Mengenal Nilai Kosong (*Null Safety* Dasar)
Kadang sebuah data belum diisi oleh pengguna (kosong). Dalam Dart, nilai kosong disebut `null`. Variabel biasa **tidak boleh** bernilai `null` agar program tidak error mendadak. Jika sebuah variabel memang boleh kosong, tambahkan tanda tanya `?` setelah tipe datanya.

```dart
// langkah_04_null_safety.dart
void main() {
  String namaPembeli = 'Andi'; // Wajib ada isi
  String? catatanPedas;        // Boleh kosong (null) karena ada tanda ?

  // Operator ?? memberi nilai cadangan jika catatanPedas masih null
  String teksCatatan = catatanPedas ?? 'Tidak ada catatan';

  print('Pembeli : $namaPembeli');
  print('Catatan : $teksCatatan');

  // Jika nanti catatanPedas diisi:
  catatanPedas = 'Sambal dipisah';
  print('Catatan terbaru: ${catatanPedas ?? 'Tidak ada catatan'}');
}
```

---

### Langkah 4.5: Struktur Percabangan (`if`, `else`, `else if`, `switch`)
Percabangan membuat program bisa memilih tindakan yang berbeda berdasarkan suatu syarat.

#### A. Percabangan `if` dan `else` (2 Pilihan)
```dart
// langkah_05a_if_else.dart
void main() {
  int nilai = 78;

  if (nilai >= 75) {
    print('Status: Lulus');
  } else {
    print('Status: Tidak Lulus');
  }
}
```

#### B. Percabangan Bertingkat `if - else if - else` (Banyak Pilihan Rentang)
```dart
// langkah_05b_else_if.dart
void main() {
  int nilai = 82;
  String grade;

  if (nilai >= 80) {
    grade = 'A';
  } else if (nilai >= 70) {
    grade = 'B';
  } else if (nilai >= 60) {
    grade = 'C';
  } else {
    grade = 'D';
  }

  print('Nilai: $nilai -> Grade: $grade');
}
```

#### C. Percabangan `switch` (Memilih Berdasarkan Nilai Pasti)
```dart
// langkah_05c_switch.dart
void main() {
  int pilihanMenu = 2;

  switch (pilihanMenu) {
    case 1:
      print('Anda memilih Nasi Goreng (Rp15000)');
      break;
    case 2:
      print('Anda memilih Mie Ayam (Rp12000)');
      break;
    case 3:
      print('Anda memilih Es Teh Manis (Rp5000)');
      break;
    default:
      print('Nomor menu tidak tersedia');
  }
}
```

---

### Langkah 4.6: Struktur Perulangan (`for` dan `while`)
Jika Anda ingin mencetak baris `Pesanan ke-1` sampai `Pesanan ke-5`, tidak perlu menulis `print()` lima kali. Gunakan perulangan (*loop*).

```dart
// langkah_06_perulangan.dart
void main() {
  // 1. Perulangan for: jelas awal, syarat berhenti, dan langkah tambahannya (i++)
  print('=== Hitung 1 sampai 5 dengan FOR ===');
  for (int i = 1; i <= 5; i++) {
    print('Antrean ke-$i');
  }

  // 2. Perulangan while: mengulang selama kondisi di dalam kurung masih true
  print('=== Hitung mundur dengan WHILE ===');
  int sisaWaktu = 3;
  while (sisaWaktu > 0) {
    print('Pesanan siap dalam $sisaWaktu detik...');
    sisaWaktu--; // Mengurangi 1 setiap putaran agar tidak berputar selamanya
  }
  print('Pesanan selesai!');
}
```

**Penelusuran Putaran `for` (*Tracing*):**

| Putaran | Nilai `i` | Syarat `i <= 5` | Output yang Dicetak | Nilai `i` Setelah `i++` |
| :--- | :--- | :--- | :--- | :--- |
| ke-1 | `1` | `true` | `Antrean ke-1` | `2` |
| ke-2 | `2` | `true` | `Antrean ke-2` | `3` |
| ke-3 | `3` | `true` | `Antrean ke-3` | `4` |
| ke-4 | `4` | `true` | `Antrean ke-4` | `5` |
| ke-5 | `5` | `true` | `Antrean ke-5` | `6` |
| ke-6 | `6` | `false` *(berhenti)* | — | — |

---

### Langkah 4.7: Menyimpan Banyak Data dengan `List`, `Set`, dan `Map`
Saat data lebih dari satu (misalnya daftar 4 nama menu), menyimpannya di `menu1`, `menu2`, `menu3`, `menu4` sangat tidak praktis. Gunakan *Collection*:

```dart
// langkah_07_collections.dart
void main() {
  // 1. LIST: Daftar berurutan (indeks dimulai dari 0)
  List<String> daftarMenu = ['Nasi Goreng', 'Mie Ayam', 'Es Teh'];
  daftarMenu.add('Soto Ayam'); // Menambah data baru ke daftar

  print('Menu pertama (indeks 0): ${daftarMenu[0]}');
  print('Semua menu:');
  for (var menu in daftarMenu) {
    print('- $menu');
  }

  // 2. SET: Daftar nilai unik (data kembar otomatis dibuang)
  Set<String> kategori = {'Makanan', 'Minuman', 'Makanan'};
  print('Kategori unik: $kategori'); // Hanya mencetak {Makanan, Minuman}

  // 3. MAP: Menyimpan 1 paket data berpasangan (kunci: nilai)
  Map<String, dynamic> satuMenu = {
    'nama': 'Nasi Goreng',
    'harga': 15000,
    'tersedia': true,
  };
  print('Nama dari Map  : ${satuMenu['nama']}');
  print('Harga dari Map : Rp${satuMenu['harga']}');
}
```

---

### Langkah 4.8: Menggabungkan Semuanya pada Studi Kasus `KantinKampus`
Sekarang kita gabungkan **variabel**, **`List` + `Map`**, **`for-in`**, dan **`if-else`** yang sudah Anda pelajari di Langkah 4.1–4.7 untuk menampilkan daftar menu `KantinKampus` dan menghitung total harga menu yang tersedia.

```dart
// langkah_08_kantin_kampus.dart
void main() {
  // List berisi kumpulan Map (1 Map = 1 baris data menu)
  List<Map<String, dynamic>> menuKantin = [
    {'nama': 'Nasi Goreng', 'harga': 15000, 'tersedia': true},
    {'nama': 'Ayam Geprek', 'harga': 18000, 'tersedia': false},
    {'nama': 'Es Teh Manis', 'harga': 5000, 'tersedia': true},
    {'nama': 'Soto Ayam', 'harga': 14000, 'tersedia': true},
  ];

  print('=== MENU KANTINKAMPUS ===');
  int jumlahTersedia = 0;

  for (var item in menuKantin) {
    if (item['tersedia'] == true) {
      print('- ${item['nama']} : Rp${item['harga']}');
      jumlahTersedia++;
    } else {
      print('- ${item['nama']} : [STOK HABIS]');
    }
  }

  print('Jumlah menu tersedia: $jumlahTersedia');
}
```

---

## 5. Verifikasi Output & Panduan Troubleshooting

### Tabel Ekspektasi Output Normal

| Langkah Uji | Hasil yang Harus Muncul di Console |
| :--- | :--- |
| **Langkah 4.1** | Mencetak teks sambutan beserta nama menu `Nasi Goreng`, `Rp15000`, `4.8`, dan `true`. |
| **Langkah 4.2** | Mencetak `Total bayar : Rp45000`, `Kembalian : Rp5000`, dan `3 kotak, sisa 1 kue`. |
| **Langkah 4.3** | Mencetak `Uang cukup? true`, `Uang pas? false`, `Bisa pesan? true`, `Bisa bayar? true`. |
| **Langkah 4.4** | Mencetak `Tidak ada catatan`, lalu berubah menjadi `Sambal dipisah` setelah diisi. |
| **Langkah 4.5** | Mencetak `Status: Lulus`, `Nilai: 82 -> Grade: A`, dan `Anda memilih Mie Ayam (Rp12000)`. |
| **Langkah 4.6** | Mencetak `Antrean ke-1` hingga `Antrean ke-5` lalu hitung mundur `3, 2, 1`. |
| **Langkah 4.7** | Mencetak indeks `0` (`Nasi Goreng`), 4 menu, `Set` berisi 2 kategori unik, dan nilai dari `Map`. |
| **Langkah 4.8** | Menampilkan 4 menu dengan `Ayam Geprek : [STOK HABIS]` dan `Jumlah menu tersedia: 3`. |

### Kesalahan Umum Pemula & Cara Memperbaikinya

| Pesan Error yang Muncul | Penyebab Umum | Cara Mengatasinya |
| :--- | :--- | :--- |
| `Error: Expected ';' after this.` | Lupa menulis tanda titik koma `;` di akhir baris. | Tambahkan `;` di ujung baris kode yang dilaporkan. |
| `Error: A value of type 'int' can't be assigned to a variable of type 'String'.` | Variabel `var nama = 'Budi';` diisi angka `nama = 20;`. | Tipe `var` sudah dikunci dari nilai awal. Gunakan teks untuk `nama` atau buat variabel angka terpisah. |
| `Error: The value 'null' can't be assigned to a variable of type 'String'` | Mengisi `null` ke variabel biasa tanpa tanda `?`. | Ubah `String` menjadi `String?` jika memang boleh kosong. |
| `Error: Can't assign to the final variable` | Mencoba mengganti nilai variabel yang memakai `final` atau `const`. | Ubah `final`/`const` menjadi `var` atau tipe data biasa jika nilainya perlu berubah. |
| Program `while` tidak berhenti (*infinite loop*) | Lupa mengubah nilai penghitung di dalam blok `while`. | Pastikan ada baris pengubah kondisi seperti `sisaWaktu--;` atau `i++;` di dalam kurung kurawal `{ ... }`. |
| `RangeError (index)` | Mengakses `daftarMenu[3]` padahal isi `List` hanya ada 3 item (indeks `0, 1, 2`). | Ingat indeks `List` dimulai dari `0`, bukan `1`. Gunakan `for-in` agar lebih aman. |

---

## 6. Praktikum & Latihan Bertingkat

*Gunakan data acuan berikut untuk menyelesaikan soal latihan mulai dari yang paling sederhana hingga gabungan:*

### Data Acuan Praktikum
| No | Nama Menu | Kategori | Harga | Tersedia |
| :--- | :--- | :--- | :--- | :--- |
| 1 | `Nasi Goreng` | `Makanan` | `15000` | `true` |
| 2 | `Mie Ayam` | `Makanan` | `12000` | `true` |
| 3 | `Ayam Geprek` | `Makanan` | `18000` | `false` |
| 4 | `Es Teh Manis` | `Minuman` | `5000` | `true` |

---

### Bagian A — Latihan Dasar (Satu Konsep per Soal)
1. **Variabel & Output:** Buat variabel `namaMahasiswa`, `nim`, `jurusan`, dan `semester`, lalu cetak seluruhnya ke layar dengan format rapi.
2. **Operasi Hitung:** Simpan `harga = 12000`, `jumlah = 4`, dan `uangBayar = 50000`. Hitung `totalBelanja` dan `kembalian`, lalu tampilkan hasilnya.
3. **Perbandingan & Percabangan:** Buat variabel `umur = 17`. Jika `umur >= 17`, cetak `'Boleh membuat KTP'`, selain itu cetak `'Belum cukup umur'`.
4. **Percabangan Bertingkat:** Buat variabel `totalBelanja = 60000`. Jika `totalBelanja >= 50000`, beri diskon `10%` (`0.1`), jika tidak maka diskon `0`. Hitung dan tampilkan total yang harus dibayar.
5. **Perulangan `for`:** Gunakan perulangan `for` untuk menampilkan angka genap dari `2` sampai `10` (`2, 4, 6, 8, 10`).

### Bagian B — Latihan Menengah & Gabungan (`KantinKampus`)
6. **`List` & `for-in`:** Buat `List<String>` berisi 4 nama teman kelas Anda, tambahkan 1 nama lagi menggunakan `.add()`, lalu tampilkan semuanya bernomor urut `1.` s.d. `5.`.
7. **Mengolah Daftar Menu `KantinKampus`:** Simpan keempat menu pada **Data Acuan Praktikum** ke dalam `List<Map<String, dynamic>>`. Tampilkan hanya menu yang `tersedia == true`, dan hitung total harga jika seseorang membeli 1 porsi dari seluruh menu yang tersedia tersebut.

### Bagian C — Latihan Transfer Kasus (Luar Kantin)
8. **Sistem Nilai Akademik:** Buat program yang menyimpan `nama = 'Sinta'` dan `nilai = 76`. Tentukan grade (`>= 80: A`, `>= 70: B`, `>= 60: C`, `< 60: D`) dan status kelulusan (`>= 70: Lulus`, `< 70: Mengulang`).
9. **Inventori Barang Sederhana:** Simpan 3 barang (`nama`, `stok`, `harga`) dalam `List<Map<String, dynamic>>`. Tampilkan barang mana saja yang stoknya habis (`stok == 0`) dengan pesan `'[PERLU RESTOCK]'`.

---

## 7. Panduan Evaluasi, Target Output Visual, & Checklist Mandiri

### A. Uji Pemahaman & Baca Kode
*Jawablah tanpa menjalankan kode terlebih dahulu, lalu buktikan hasilnya di DartPad:*
1. Apa perbedaan utama antara `int`, `double`, `String`, dan `bool`?
2. Kapan kita memakai `if-else` dan kapan lebih rapi memakai `switch`?
3. Perhatikan kode berikut dan tebak output akhirnya:
   ```dart
   void main() {
     int total = 0;
     for (int i = 1; i <= 4; i++) {
       if (i % 2 == 0) {
         total = total + i;
       }
     }
     print('Hasil akhir: $total');
   }
   ```
4. Perbaiki kesalahan pada 4 baris kode berikut:
   ```dart
   void main() {
     var harga = 10000;
     harga = 'sepuluh ribu';
     print(harga)
   }
   ```

### B. Target Output Visual Latihan (Pencocokan Mandiri)
*Cocokkan keluaran program Anda pada Bagian 6 dengan contoh tampilan berikut:*

```text
--- TARGET OUTPUT SOAL 2 (Operasi Hitung) ---
Total Belanja : Rp48000
Kembalian     : Rp2000

--- TARGET OUTPUT SOAL 4 (Diskon Belanja) ---
Total Belanja : Rp60000
Diskon 10%    : Rp6000
Total Bayar   : Rp54000

--- TARGET OUTPUT SOAL 7 (Menu Tersedia KantinKampus) ---
=== MENU SIAP PESAN ===
- Nasi Goreng : Rp15000
- Mie Ayam : Rp12000
- Es Teh Manis : Rp5000
Total harga 1 porsi semua menu tersedia: Rp32000
```

### C. Checklist Kesiapan Teknis (*Minimum Viable Output* P1)
- [ ] Berhasil menulis dan menjalankan program `void main()` tanpa error di DartPad atau VS Code.
- [ ] Mampu membedakan tipe data dasar (`String`, `int`, `double`, `bool`) serta `var`, `final`, dan `const`.
- [ ] Mampu membuat operasi hitung (`+`, `-`, `*`, `/`) dan perbandingan (`>=`, `==`).
- [ ] Mampu membuat keputusan dengan `if-else` dan mengulang proses dengan `for` / `for-in`.
- [ ] Mampu menyimpan dan menampilkan data menu `KantinKampus` menggunakan `List<Map<String, dynamic>>`.

---

## 8. Ringkasan Cepat & Refleksi Pemahaman

### Ringkasan Cepat Modul 01

| Materi | Pola Penulisan Inti | Inti Kegunaan |
| :--- | :--- | :--- |
| **Variabel** | `String nama = 'Andi'; int umur = 19;` | Tempat menyimpan satu nilai sesuai jenis datanya. |
| **Aritmetika** | `int total = harga * jumlah;` | Menghitung angka. |
| **Perbandingan** | `bool lulus = nilai >= 75;` | Menghasilkan `true` atau `false` untuk syarat keputusan. |
| **Percabangan** | `if (syarat) { ... } else { ... }` | Memilih jalur kode mana yang dijalankan. |
| **Perulangan** | `for (int i = 1; i <= 5; i++) { ... }` | Mengulang kode secara otomatis. |
| **List & Map** | `List<Map<String, dynamic>> data = [...];` | Menyimpan banyak baris data berlabel (seperti daftar menu). |

### Refleksi Pemahaman
1. Bagian mana dari langkah `4.1` hingga `4.8` yang paling mudah Anda pahami, dan bagian mana yang masih perlu diulang?
2. Jika aplikasi `KantinKampus` memiliki 50 menu, mengapa menyimpannya dalam `List<Map<String, dynamic>>` jauh lebih baik daripada membuat 50 variabel `menu1`, `menu2`, ..., `menu50`?
3. Pada **Modul 02**, kita akan belajar cara membungkus potongan logika berulang menjadi **Function** dan merapikan data menu menggunakan **Class / Object** agar kode tidak lagi rawan salah ketik nama *key* di `Map`.
