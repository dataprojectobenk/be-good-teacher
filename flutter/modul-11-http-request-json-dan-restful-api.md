# Modul 11: HTTP Request, JSON Parsing, & Integrasi RESTful API

**Mata Kuliah / Program:** Pemrograman Mobile (Flutter & Dart) — Pertemuan 11 (170 Menit)  
**Fase 4:** Backend Integration & Software Architecture (`REST API & JSON → Layered Architecture & Auth`)  
**Continuous Case Study:** `KantinKampus` *(Tahap 11: Mengambil Katalog Menu, Login Bearer Token, CRUD Menu, & Mengirim Pesanan ke Backend Go + SQLite)*

---

## 1. Prasyarat, Jembatan Konsep, & Peta Alur

### Prasyarat Awal
- Memahami **Class & Constructor** Dart (Modul 02) untuk membuat model data `MenuFood`.
- Memahami **`StatefulWidget`**, **`Future`**, **`async` / `await`**, serta **`try-catch`** (Modul 09) untuk menangani proses jaringan yang membutuhkan waktu tunggu.
- Memahami dasar **Form & Input** (Modul 10) untuk mengirim data masukan pengguna ke server.

### Jembatan Konsep: Definisi & Peran REST API (*Why Before How*)

#### Definisi API dan REST API
- **API (*Application Programming Interface*)** adalah sekumpulan aturan, protokol, dan antarmuka yang menjadi jembatan komunikasi antar dua perangkat lunak agar dapat saling bertukar data dan fungsi tanpa harus membuka isi internal kodenya secara langsung.
- **REST API (*Representational State Transfer API*)** adalah jenis API berbasis web yang mengikuti prinsip arsitektur REST, di mana komunikasi antara **Client** (misalnya aplikasi Flutter) dan **Server** (misalnya `kantin-kampus-api.exe`) dilakukan melalui protokol **HTTP** dengan aturan standar:
  1. **Client–Server:** Tampilan antarmuka (Flutter) dipisahkan sepenuhnya dari penyimpanan data (SQLite di server).
  2. **Stateless:** Setiap permintaan (*request*) membawa informasi lengkap yang dibutuhkan server (seperti URL tujuan, payload, dan *Bearer Token* di header) tanpa bergantung pada memori sesi tersimpan di layar client.
  3. **Berbasis Resource & Pertukaran JSON:** Setiap data dianggap sebagai *resource* (seperti `/menus`, `/orders`) yang dimanipulasi menggunakan metode HTTP (`GET`, `POST`, `PUT`, `DELETE`) dan umumnya bertukar data dalam format **JSON**.

#### Mengapa Aplikasi Flutter Membutuhkan REST API?
Pada pertemuan sebelumnya, daftar menu `KantinKampus` masih ditulis langsung di dalam kode Dart (*hardcoded*). Jika pengelola kantin ingin mengubah harga atau menambah menu baru, kode aplikasi harus diedit dan dipasang ulang oleh semua pengguna.

Dengan **REST API**, data disimpan terpusat di **Server & Database** (pada modul ini memakai **`kantin-kampus-api.exe`** berbasis Go dan SQLite). Bayangkan restoran: **Flutter** adalah **Pembeli**, **Database SQLite** adalah **Dapur**, dan **REST API** adalah **Pelayan** yang mengantar pesanan (*Request*) dan membawakan hasil (*Response*).

```text
+-----------------------+    1. HTTP Request (Pesan ke Pelayan)    +------------------------------+
|  Aplikasi Flutter     | ---------------------------------------> |  REST API (kantin-kampus-api)|
|  (Client / Pembeli)   |    Method + Endpoint + Header + Payload  |  (Pelayan di Port 8080)      |
|                       |                                          |         |                    |
|  - jsonEncode (kirim) | <--------------------------------------- |         v                    |
|  - jsonDecode (baca)  |    2. HTTP Response (Balasan Pelayan)    |  Database SQLite (Dapur)     |
+-----------------------+    Status Code + JSON Response Body      |  (kantin_kampus.db)          |
                                                                   +------------------------------+
```

### Tujuan Pembelajaran & Peta Kompetensi (*Resource-Aware*)
Setelah menyelesaikan Modul 11, Anda diharapkan mampu:
1. Menjelaskan pengertian **REST API**, **Endpoint**, **HTTP Method**, **Header**, **Payload**, **JSON**, dan **Response Status Code**.
2. Membaca dan menguji endpoint REST API secara langsung sebelum mengintegrasikannya ke aplikasi mobile.
3. Melakukan *deserialization* (`fromJson`) dan *serialization* (`toJson`) antara teks JSON dan kelas Model Dart.
4. Menghubungkan aplikasi Flutter ke backend lokal **`kantin-kampus-api.exe`** menggunakan paket `http`, lengkap dengan **Loading State**, **Error State**, dan **Empty State**.
5. Melakukan **Register / Login** untuk memperoleh **Bearer Token** serta mengirimkannya pada header `Authorization` untuk endpoint CRUD yang dilindungi.

| Tingkat Prioritas | Cakupan Materi Pertemuan 11 |
| :--- | :--- |
| **Core (Wajib Dikuasai)** | Konsep REST API, *Endpoint*, *Payload*, *JSON* (Object & Array), *Response Code* (`200`, `201`, `400`, `401`, `404`, `500`), `GET` & `POST`, `jsonDecode()`, `jsonEncode()`, model `MenuFood.fromJson()`, `try-catch`, *Loading/Error/Empty State*. |
| **Supporting (Penguatan)** | Autentikasi (`POST /auth/login`) untuk mengambil Bearer Token, operasi `POST`/`PUT`/`DELETE /menus`, serta `POST /orders` dengan header `Authorization: Bearer <token>`. |
| **Enrichment (Pengayaan)** | Query filter dinamis (`GET /menus?kategori=...&search=...`) serta registrasi akun baru (`POST /auth/register`). |
| **Minimum Viable Output** | Mahasiswa memahami anatomi request–response REST API dan berhasil menampilkan katalog `GET /menus` serta mengirim `POST /orders` / `POST /menus` ke `kantin-kampus-api.exe`. |

---

## 2. Fondasi REST API: Endpoint, Payload, JSON, & Response Code

Sebelum menulis kode Flutter, pahami lima komponen utama yang selalu hadir dalam komunikasi REST API:

### A. Anatomi URL & Endpoint
**Endpoint** adalah alamat spesifik pada server yang mewakili suatu sumber daya (*resource*) atau layanan tertentu (ibarat nomor loket di kantor pelayanan).

Perhatikan contoh URL lengkap berikut:
```text
http://localhost:8080/menus?kategori=Makanan
\________/ \________/\____/ \_______________/
 Protokol   Host:Port Endpoint  Query Parameter (Opsional)
\____________________/
      Base URL
```

| Istilah | Contoh | Penjelasan |
| :--- | :--- | :--- |
| **Base URL** | `http://localhost:8080` | Alamat dasar tempat server backend berjalan (domain/IP + nomor port). |
| **Endpoint (Path)** | `/menus`, `/auth/login`, `/orders` | Jalur tujuan spesifik sesuai fitur yang ingin diakses. |
| **Path Parameter** | `/menus/1` | Angka `1` di dalam jalur menunjuk **1 data spesifik** (menu dengan `id = 1`). |
| **Query Parameter** | `?kategori=Makanan&tersedia=true` | Parameter setelah tanda `?` untuk menyaring (*filter*) atau mencari data. |

### B. HTTP Method & Request Header
**HTTP Method** memberi tahu server *tindakan apa* yang ingin dilakukan pada sebuah endpoint, sedangkan **Header** berisi metadata/identitas pengirim (seperti jenis data dan kartu akses).

| HTTP Method | Operasi CRUD | Contoh Endpoint di Backend | Pakai Payload Body? |
| :--- | :--- | :--- | :--- |
| **`GET`** | *Read* (Mengambil data) | `GET /menus`, `GET /menus/1` | **Tidak** (hanya meminta data) |
| **`POST`** | *Create* (Menambah/Mengirim data) | `POST /auth/login`, `POST /menus`, `POST /orders` | **Ya** (membawa data baru) |
| **`PUT`** | *Update* (Mengubah data) | `PUT /menus/1` | **Ya** (membawa data perubahan) |
| **`DELETE`** | *Delete* (Menghapus data) | `DELETE /menus/1` | Umumnya **Tidak** (cukup ID di URL) |

**Dua Header yang Paling Sering Dipakai:**
- `'Content-Type': 'application/json'` → Memberi tahu server bahwa data payload yang kita kirim berbentuk JSON.
- `'Authorization': 'Bearer <token>'` → Menyertakan "tiket izin masuk" (*Bearer Token*) agar server mengizinkan operasi pada endpoint yang dilindungi.

### C. Apa Itu Payload (Request Body)?
**Payload** (sering disebut *Request Body*) adalah **muatan data** yang dikirim oleh Client ke Server ketika melakukan `POST` atau `PUT`.

Sebagai analogi: saat `POST /menus`, endpoint `/menus` adalah alamat tujuannya, sedangkan rincian nama makanan dan harga yang Anda kirim adalah **payload**-nya:

```json
{
  "nama": "Bakso Urat",
  "harga": 16000,
  "kategori": "Makanan",
  "deskripsi": "Bakso sapi hangat dengan kuah kaldu",
  "tersedia": true
}
```

### D. Mengenal Format JSON (*JavaScript Object Notation*)
Server Go, backend PHP/Node.js, dan aplikasi Flutter/Dart ditulis dengan bahasa yang berbeda. **JSON** adalah format teks netral yang disepakati bersama sebagai "bahasa penerjemah" pertukaran data.

**Aturan Penting Penulisan JSON:**
1. Seluruh nama kunci (*key*) dan nilai teks (*string*) **wajib memakai tanda kutip ganda (`"..."`)**, bukan kutip tunggal (`'...'`).
2. Data tidak boleh diakhiri koma menggantung (*trailing comma*) pada elemen terakhir.
3. Mendukung tipe data dasar: teks (`"Nasi Goreng"`), angka (`15000` / `4.5`), logika (`true`/`false`), kosong (`null`), **JSON Object** (`{ ... }`), dan **JSON Array** (`[ ... ]`).

| Bentuk JSON | Penulisan JSON | Padanan di Bahasa Dart |
| :--- | :--- | :--- |
| **JSON Object** *(1 data berlabel)* | `{"id": 1, "nama": "Soto", "harga": 14000}` | `Map<String, dynamic>` |
| **JSON Array** *(daftar banyak data)* | `[{"id": 1, ...}, {"id": 2, ...}]` | `List<dynamic>` atau `List<Map<String, dynamic>>` |

Backend `kantin-kampus-api.exe` mengembalikan JSON dengan format pembungkus (*wrapper*) yang konsisten seperti berikut:

```json
{
  "success": true,
  "message": "Daftar menu berhasil diambil",
  "data": [
    {
      "id": 1,
      "nama": "Nasi Goreng Spesial",
      "harga": 15000,
      "kategori": "Makanan",
      "deskripsi": "Nasi goreng dengan telur mata sapi dan suwiran ayam",
      "foto_url": "/uploads/nasi-goreng.png",
      "tersedia": true
    }
  ]
}
```

### E. HTTP Response & Response Code (Status Code)
Setiap kali menerima *Request*, server selalu mengirim balik **HTTP Response** yang terdiri dari dua bagian utama:
1. **Response Status Code** (angka 3 digit sebagai rangkuman cepat apakah permintaan berhasil atau gagal).
2. **Response Body** (isi pesan atau data JSON balasan dari server).

Status Code dikelompokkan berdasarkan digit pertamanya:
- **`2xx` (Sukses):** Permintaan dipahami dan berhasil dijalankan oleh server.
- **`4xx` (Kesalahan dari Sisi Client):** Ada kekeliruan dari pengirim (salah ketik URL, payload kurang, atau tidak punya izin/token).
- **`5xx` (Kesalahan di Sisi Server):** Permintaan client benar, tetapi server mengalami gangguan internal saat memprosesnya.

| Kode | Nama Status | Makna Praktis di Backend `kantin-kampus-api.exe` |
| :--- | :--- | :--- |
| **`200`** | `OK` | Request `GET`, `PUT`, `DELETE`, atau `POST /auth/login` berhasil diproses. |
| **`201`** | `Created` | Data baru berhasil disimpan di SQLite (`POST /auth/register`, `POST /menus`, `POST /orders`). |
| **`400`** | `Bad Request` | Format JSON payload rusak atau field wajib (mis. `nama`, `harga`) kosong/tidak valid. |
| **`401`** | `Unauthorized` | Header `Authorization: Bearer <token>` kosong, token salah/kedaluwarsa, atau email/password login keliru. |
| **`404`** | `Not Found` | URL endpoint salah atau ID menu yang diminta (mis. `/menus/999`) tidak ditemukan di database. |
| **`409`** | `Conflict` | Mendaftar di `POST /auth/register` memakai email yang sudah terdaftar. |
| **`500`** | `Internal Server Error` | Terjadi error tak terduga di dalam program server/database. |

### F. Kamus Fungsi Paket `http` & `dart:convert` di Flutter

| Fungsi / Properti Dart | Paket | Kegunaan |
| :--- | :--- | :--- |
| `http.get(Uri.parse(url))` | `package:http` | Mengirim HTTP GET dan mengembalikan `Future<http.Response>`. |
| `http.post(uri, headers: {...}, body: ...)` | `package:http` | Mengirim HTTP POST beserta header & JSON string pada `body` (*payload*). |
| `http.put(...)` / `http.delete(...)` | `package:http` | Mengirim HTTP PUT atau DELETE ke server. |
| `response.statusCode` | `http.Response` | Membaca angka *Response Code* balasan server (`200`, `201`, `401`, dll.). |
| `response.body` | `http.Response` | Teks mentah JSON pada *Response Body* yang dikirim server. |
| `jsonDecode(response.body)` | `dart:convert` | Mengubah teks JSON menjadi `Map<String, dynamic>` atau `List<dynamic>`. |
| `jsonEncode(mapData)` | `dart:convert` | Mengubah `Map`/`List` Dart menjadi teks JSON untuk dikirim sebagai *payload*. |

---

## 3. Persiapan Lingkungan & Menjalankan Server Latihan (`kantin-kampus-api.exe`)

Untuk praktikum ini Anda tidak perlu menginstal Go maupun server database eksternal. Pengajar telah menyediakan file executable **`kantin-kampus-api.exe`** (folder terpisah `kantin-kampus-api/dist/`) yang sudah memuat SQLite di dalamnya.

### Langkah A: Menyalakan Server Backend Lokal
1. Salin berkas **`kantin-kampus-api.exe`** ke folder kerja latihan Anda (misalnya `C:\latihan_api\`), lalu klik dua kali (atau jalankan lewat PowerShell):
   ```powershell
   .\kantin-kampus-api.exe
   ```
2. Server akan membuat database **`kantin_kampus.db`** otomatis dengan 6 menu awal dan 1 akun demo (`mahasiswa@kantinkampus.test` / password `rahasia123`), lalu menampilkan alamat akses di konsol.
3. Uji di browser dengan membuka **`http://localhost:8080/menus`**. Jika muncul teks JSON daftar 6 menu, server siap digunakan. *(Biarkan jendela terminal server tetap terbuka selama Anda berlatih)*.

### Langkah B: Mengintip Endpoint, Payload, & Response Code Sebelum Menulis Kode Flutter
Sebelum masuk ke kode Dart, biasakan menguji API langsung agar Anda melihat bentuk nyata **Endpoint**, **Payload**, **JSON**, dan **Status Code**:
1. **Uji `GET` via Browser:** Buka `http://localhost:8080/menus` dan `http://localhost:8080/menus/1` di peramban untuk melihat JSON Array dan JSON Object balasan server. Lalu coba buka `http://localhost:8080/menus/999` untuk melihat bagaimana server merespons status `404 Not Found`.
2. **Uji `POST` + Payload + Response Code via PowerShell / Postman / Thunder Client:**
   ```powershell
   # Uji POST /auth/login dengan payload JSON email & password demo
   Invoke-RestMethod -Uri "http://localhost:8080/auth/login" `
     -Method POST `
     -ContentType "application/json" `
     -Body '{"email":"mahasiswa@kantinkampus.test","password":"rahasia123"}'
   ```
   Perhatikan balasan JSON-nya: di dalam `"data"` terdapat `"token"` yang nantinya dikirim sebagai `Authorization: Bearer <token>`.

### Langkah C: Menentukan `baseUrl` di Aplikasi Flutter
Alamat `localhost` pada Emulator Android merujuk ke perangkat emulator itu sendiri, bukan ke laptop Anda. Gunakan aturan berikut:

| Lingkungan Pengujian Flutter | Nilai `baseUrl` yang Benar |
| :--- | :--- |
| **Flutter Web (Chrome) / Windows Desktop** | `'http://localhost:8080'` |
| **Android Emulator** | `'http://10.0.2.2:8080'` |
| **HP Android Fisik (1 Jaringan Wi-Fi)** | `'http://<IP-Laptop-Dari-Banner-Server>:8080'` *(mis. `http://192.168.1.15:8080`)* |

### Langkah D: Konfigurasi Proyek Flutter (`pubspec.yaml` & Izin Android)
1. Tambahkan paket `http` pada `pubspec.yaml` proyek Flutter Anda:
   ```yaml
   # pubspec.yaml
   dependencies:
     flutter:
       sdk: flutter
     http: ^1.2.0
   ```
   Lalu jalankan:
   ```bash
   flutter pub get
   ```
2. **Khusus Android (Emulator / HP Fisik):** Buka `android/app/src/main/AndroidManifest.xml`, pastikan izin internet dan `usesCleartextTraffic="true"` (agar Android mengizinkan koneksi `http://` lokal tanpa HTTPS) terpasang:
   ```xml
   <!-- android/app/src/main/AndroidManifest.xml -->
   <manifest xmlns:android="http://schemas.android.com/apk/res/android">
       <uses-permission android:name="android.permission.INTERNET" />
       <application
           android:usesCleartextTraffic="true"
           ...>
   ```

---

## 4. Langkah Praktik Bertingkat — Studi Kasus `KantinKampus`

### Langkah 4.1 (Dasar — Dart Console): Menguji `GET /menus` dan Membaca Response Mentah
Sebelum masuk ke widget Flutter, jalankan program **Dart Console** murni (`dart run`) untuk memahami alur *HTTP Request → Status Code → `jsonDecode`* di terminal secara langsung.

```dart
// bin/cek_api_console.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

// Ganti menjadi 'http://10.0.2.2:8080' jika nanti dijalankan di Android Emulator
const String baseUrl = 'http://localhost:8080';

Future<void> main() async {
  final url = Uri.parse('$baseUrl/menus');
  print('Mengirim GET ke: $url');

  try {
    final response = await http.get(url);
    print('Status Code: ${response.statusCode}');

    if (response.statusCode == 200) {
      // Ubah string JSON menjadi Map<String, dynamic>
      final Map<String, dynamic> bodyJson = jsonDecode(response.body);
      final List<dynamic> listData = bodyJson['data'];

      print('Jumlah menu diterima: ${listData.length}');
      for (var item in listData) {
        print('- ${item['nama']} (Rp${item['harga']}) | Foto: ${item['foto_url']}');
      }
    } else {
      print('Server merespons error: ${response.body}');
    }
  } catch (e) {
    print('Gagal terhubung ke server: $e');
  }
}
```

---

### Langkah 4.2 (Raw Page Flutter — Data *Hardcoded*): Membuat Tampilan Halaman Utuh
Sebelum menghubungkan aplikasi ke server, buat terlebih dahulu **halaman Flutter yang sudah utuh secara tampilan** menggunakan **data *sample* lokal (*hardcoded*)**. Dengan cara ini, Anda dapat memastikan desain kartu menu dan `ListView.builder` berjalan sempurna sebelum berurusan dengan jaringan, JSON, maupun model.

```dart
// lib/pages/menu_api_page.dart (Tahap 1: Raw Page dengan Data Sample Hardcoded)
import 'package:flutter/material.dart';

class MenuApiPage extends StatefulWidget {
  const MenuApiPage({super.key});

  @override
  State<MenuApiPage> createState() => _MenuApiPageState();
}

class _MenuApiPageState extends State<MenuApiPage> {
  // Data sample sementara (hardcoded) sebelum terhubung ke REST API
  final List<Map<String, dynamic>> sampleMenus = [
    {
      'nama': 'Nasi Goreng Spesial',
      'harga': 15000,
      'kategori': 'Makanan',
      'deskripsi': 'Nasi goreng dengan telur mata sapi dan suwiran ayam',
      'tersedia': true,
    },
    {
      'nama': 'Mie Ayam Bakso',
      'harga': 14000,
      'kategori': 'Makanan',
      'deskripsi': 'Mie kenyal dengan topping ayam kecap dan 2 butir bakso',
      'tersedia': true,
    },
    {
      'nama': 'Kopi Susu Gula Aren',
      'harga': 12000,
      'kategori': 'Minuman',
      'deskripsi': 'Espresso dengan susu segar dan gula aren',
      'tersedia': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog KantinKampus'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Nanti dihubungkan ke fetchMenus() pada Langkah 4.4
            },
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return ListView.builder(
      itemCount: sampleMenus.length,
      itemBuilder: (context, index) {
        final menu = sampleMenus[index];
        final bool tersedia = menu['tersedia'] as bool;

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.fastfood, color: Colors.orange),
            ),
            title: Text(menu['nama']),
            subtitle: Text('${menu['kategori']} • ${menu['deskripsi']}'),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Rp${menu['harga']}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  tersedia ? 'Tersedia' : 'Habis',
                  style: TextStyle(
                    fontSize: 12,
                    color: tersedia ? Colors.green : Colors.red,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
```

Jalankan halaman di atas (`MaterialApp(home: MenuApiPage())`) dan pastikan ketiga kartu menu *sample* tampil rapi di layar sebelum melangkah ke pembuatan Model.

---

### Langkah 4.3 (Pembuatan Model): Membuat Kelas `MenuFood` (`fromJson` & `toJson`)
Mengakses `item['hagra']` langsung lewat `Map` rawan salah ketik. Setelah *Raw Page* berjalan, buat berkas model **`MenuFood`** agar struktur data JSON diterjemahkan menjadi objek Dart yang aman.

```dart
// lib/models/menu_food.dart
class MenuFood {
  final int id;
  final String nama;
  final int harga;
  final String kategori;
  final String deskripsi;
  final String fotoUrl;
  final bool tersedia;

  MenuFood({
    required this.id,
    required this.nama,
    required this.harga,
    required this.kategori,
    required this.deskripsi,
    required this.fotoUrl,
    required this.tersedia,
  });

  // Deserialization: JSON Map -> Object MenuFood
  factory MenuFood.fromJson(Map<String, dynamic> json) {
    return MenuFood(
      id: json['id'] ?? 0,
      nama: json['nama'] ?? '',
      harga: json['harga'] ?? 0,
      kategori: json['kategori'] ?? 'Makanan',
      deskripsi: json['deskripsi'] ?? '',
      fotoUrl: json['foto_url'] ?? '',
      tersedia: json['tersedia'] ?? true,
    );
  }

  // Serialization: Object MenuFood -> Map (untuk dikirim via POST/PUT)
  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'harga': harga,
      'kategori': kategori,
      'deskripsi': deskripsi,
      'foto_url': fotoUrl,
      'tersedia': tersedia,
    };
  }
}
```

**Alur Konversi JSON ↔ Model Dart:**
```text
response.body (String)
   │  jsonDecode()
   ▼
Map<String, dynamic>  -->  ambil key ['data'] (List<dynamic>)
                                 │  .map((e) => MenuFood.fromJson(e)).toList()
                                 ▼
                           List<MenuFood>  --> Siap ditampilkan ke ListView.builder
```

---

### Langkah 4.4 (Penanganan API Bertahap): Mengganti Data *Hardcoded* dengan Data Server
Sekarang kita ubah `MenuApiPage` pada Langkah 4.2 agar datanya tidak lagi berasal dari `sampleMenus` (*hardcoded*), melainkan diambil langsung dari backend `kantin-kampus-api.exe`.

#### 4.4a — Mengganti `sampleMenus` dengan State Jaringan & `fetchMenus()`
Tambahkan impor `dart:convert`, `package:http/http.dart`, dan `../models/menu_food.dart` di bagian atas `lib/pages/menu_api_page.dart`. Hapus list `sampleMenus`, lalu ganti dengan variabel state jaringan, `initState()`, dan method `fetchMenus()`:

```dart
// Perubahan 1 pada _MenuApiPageState (lib/pages/menu_api_page.dart)
// Sesuaikan: localhost (Chrome/Windows) atau 10.0.2.2 (Android Emulator)
final String baseUrl = 'http://localhost:8080';

bool isLoading = true;
String? errorMessage;
List<MenuFood> menus = [];

@override
void initState() {
  super.initState();
  fetchMenus(); // Otomatis ambil data saat halaman pertama kali dibuat
}

Future<void> fetchMenus() async {
  setState(() {
    isLoading = true;
    errorMessage = null;
  });

  try {
    final response = await http.get(Uri.parse('$baseUrl/menus'));
    if (response.statusCode != 200) {
      throw Exception('Server mengembalikan status ${response.statusCode}');
    }

    final Map<String, dynamic> decoded = jsonDecode(response.body);
    final List<dynamic> rawList = decoded['data'] ?? [];

    setState(() {
      menus = rawList.map((item) => MenuFood.fromJson(item)).toList();
      isLoading = false;
    });
  } catch (e) {
    setState(() {
      errorMessage = 'Gagal memuat menu: $e';
      isLoading = false;
    });
  }
}
```

Hubungkan juga `onPressed: fetchMenus` pada tombol *Refresh* di `AppBar`.

#### 4.4b — Menyesuaikan `_buildBody()` untuk *Loading*, *Error*, *Empty*, & Foto Server
Pada method `_buildBody()` yang sudah Anda buat di Langkah 4.2, tambahkan penanganan kondisi jaringan (*Loading*, *Error*, *Empty*) di bagian atas, lalu ubah sumber `ListView.builder` dari `sampleMenus` menjadi `menus` dan tampilkan foto menu dari server menggunakan `Image.network`:

```dart
// Perubahan 2 pada _MenuApiPageState (lib/pages/menu_api_page.dart)
Widget _buildBody() {
  if (isLoading) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 12),
          Text('Memuat daftar menu dari server...'),
        ],
      ),
    );
  }

  if (errorMessage != null) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 48, color: Colors.red),
            const SizedBox(height: 12),
            Text(errorMessage!, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: fetchMenus,
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }

  if (menus.isEmpty) {
    return const Center(child: Text('Belum ada menu tersedia di server.'));
  }

  return ListView.builder(
    itemCount: menus.length,
    itemBuilder: (context, index) {
      final menu = menus[index];
      return Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: menu.fotoUrl.isNotEmpty
                ? Image.network(
                    '$baseUrl${menu.fotoUrl}',
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.fastfood),
                  )
                : const Icon(Icons.fastfood),
          ),
          title: Text(menu.nama),
          subtitle: Text('${menu.kategori} • ${menu.deskripsi}'),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Rp${menu.harga}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                menu.tersedia ? 'Tersedia' : 'Habis',
                style: TextStyle(
                  fontSize: 12,
                  color: menu.tersedia ? Colors.green : Colors.red,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
```

---

### Langkah 4.5 (Lanjut): Login untuk Mendapatkan Bearer Token & Mengirim `POST` Terproteksi
Pada backend `kantin-kampus-api.exe`, endpoint pengubahan data (`POST /menus`, `PUT /menus/{id}`, `DELETE /menus/{id}`) dan transaksi (`POST /orders`, `GET /orders`) **dilindungi oleh mekanisme Bearer Token**. Jika dikirim tanpa token yang sah, server akan menolak dengan status **`401 Unauthorized`**.

Berikut contoh fungsi untuk login dan menggunakan token yang didapat saat mengirim menu baru atau membuat pesanan:

```dart
// lib/services/auth_dan_transaksi_demo.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

const String baseUrl = 'http://localhost:8080';

// 1. Login untuk mendapatkan Bearer Token dari SQLite server
Future<String?> loginDanAmbilToken(String email, String password) async {
  final response = await http.post(
    Uri.parse('$baseUrl/auth/login'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'email': email,
      'password': password,
    }),
  );

  if (response.statusCode == 200) {
    final body = jsonDecode(response.body);
    return body['data']['token'] as String;
  }
  return null;
}

// 2. Mengirim Menu Baru (POST /menus) dengan Header Bearer Token
Future<bool> tambahMenuDenganToken({
  required String token,
  required String nama,
  required int harga,
  required String kategori,
}) async {
  final response = await http.post(
    Uri.parse('$baseUrl/menus'),
    headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    },
    body: jsonEncode({
      'nama': nama,
      'harga': harga,
      'kategori': kategori,
      'deskripsi': 'Menu baru ditambahkan dari Flutter',
      'tersedia': true,
    }),
  );

  print('Status POST /menus: ${response.statusCode}');
  return response.statusCode == 201;
}

// 3. Mengirim Pesanan (POST /orders) dengan Header Bearer Token
Future<bool> kirimPesanan({
  required String token,
  required String namaPemesan,
  required int nomorMeja,
  required int menuId,
  required int jumlah,
}) async {
  final response = await http.post(
    Uri.parse('$baseUrl/orders'),
    headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    },
    body: jsonEncode({
      'nama_pemesan': namaPemesan,
      'nomor_meja': nomorMeja,
      'catatan': 'Pesanan dari aplikasi Flutter',
      'items': [
        {'menu_id': menuId, 'jumlah': jumlah},
      ],
    }),
  );

  print('Status POST /orders: ${response.statusCode}');
  print('Body: ${response.body}');
  return response.statusCode == 201;
}
```

---

### Langkah 4.6 (Pengayaan): Mengunggah Data Foto Menu (`http.MultipartRequest`)
Selain menerima JSON, backend `kantin-kampus-api.exe` sudah dilengkapi folder foto dummy (`/uploads/*.png`) dan endpoint unggah file gambar (`multipart/form-data`). Anda bisa mengirim foto melalui dua cara:
1. **Unggah terpisah ke `POST /upload`** (mengembalikan `foto_url`), lalu kirim `foto_url` tersebut dalam JSON `POST /menus`.
2. **Kirim form + file sekaligus ke `POST /menus`** menggunakan `http.MultipartRequest`:

```dart
// lib/services/upload_menu_foto_demo.dart
import 'package:http/http.dart' as http;

const String baseUrl = 'http://localhost:8080';

Future<bool> tambahMenuDenganFoto({
  required String token,
  required String nama,
  required int harga,
  required String kategori,
  required String pathFileFoto, // Contoh path dari image_picker
}) async {
  final request = http.MultipartRequest('POST', Uri.parse('$baseUrl/menus'));
  request.headers['Authorization'] = 'Bearer $token';

  // Data teks form
  request.fields['nama'] = nama;
  request.fields['harga'] = harga.toString();
  request.fields['kategori'] = kategori;
  request.fields['deskripsi'] = 'Menu baru dengan foto';
  request.fields['tersedia'] = 'true';

  // Data file foto (field wajib bernama 'foto')
  request.files.add(await http.MultipartFile.fromPath('foto', pathFileFoto));

  final streamedResponse = await request.send();
  final responseBody = await streamedResponse.stream.bytesToString();
  print('Status Multipart POST /menus: ${streamedResponse.statusCode}');
  print('Response: $responseBody');

  return streamedResponse.statusCode == 201;
}
```

---

## 5. Verifikasi Output & Panduan Troubleshooting

### Tabel Ekspektasi Output Normal

| Skenario Pengujian | Tanda Berhasil pada Server & Flutter |
| :--- | :--- |
| **Server `.exe` dijalankan** | Terminal server mencetak banner port `:8080`, lokasi file `kantin_kampus.db`, dan akun demo `mahasiswa@kantinkampus.test`. |
| **`MenuApiPage` dibuka** | Muncul indikator loading sesaat, log terminal server mencatat `[GET] /menus -> 200`, lalu 6 kartu menu tampil di layar. |
| **Kirim `POST /menus` tanpa token** | Server menolak dengan log `401` dan JSON `"message": "Header Authorization wajib disertakan..."`. |
| **Login & kirim `POST /menus` / `POST /orders`** | Login mengembalikan `200` + string `token`; `POST` dengan header `Authorization: Bearer ...` mengembalikan `201 Created` dan data tersimpan permanen di `kantin_kampus.db`. |

### Kendala Umum & Cara Mengatasinya

| Error yang Muncul | Penyebab Umum | Cara Mengatasinya |
| :--- | :--- | :--- |
| `SocketException: Connection refused` | `kantin-kampus-api.exe` belum dijalankan, atau memakai `localhost` di dalam Android Emulator. | Jalankan `.exe` server lebih dulu; gunakan **`10.0.2.2:8080`** jika menguji lewat Android Emulator. |
| `Cleartext HTTP traffic to ... not permitted` | Android memblokir URL `http://` biasa tanpa enkripsi TLS secara bawaan. | Tambahkan `android:usesCleartextTraffic="true"` pada tag `<application>` di `AndroidManifest.xml`. |
| `401 Unauthorized` saat `POST`/`PUT`/`DELETE` | Lupa menyertakan header `Authorization: Bearer <token>`, salah spasi setelah kata `Bearer`, atau token sudah kedaluwarsa/logout. | Pastikan format persis `'Authorization': 'Bearer $token'` dan peroleh token terbaru dari `POST /auth/login`. |
| `type 'Null' is not a subtype of type 'String'` | Nama *key* JSON di `fromJson` tidak sama dengan *key* dari server (misal menulis `json['name']` padahal server mengirim `'nama'`). | Periksa JSON asli di browser/terminal dan tambahkan nilai cadangan `?? ''` di `fromJson`. |
| Gagal parsing (`List<dynamic>` vs `Map`) | Menganggap `jsonDecode(response.body)` langsung berupa `List`, padahal server membungkus array di dalam key `'data'`. | Akses `decoded['data']` terlebih dahulu sebelum melakukan `.map(...)`. |

---

## 6. Praktikum & Latihan Bertingkat

*Jalankan **`kantin-kampus-api.exe`** sebelum mengerjakan seluruh soal praktikum berikut:*

### Referensi Cepat Endpoint Server Latihan

| Operasi | Method & URL | Auth | Contoh Body JSON |
| :--- | :--- | :--- | :--- |
| Register Akun | `POST /auth/register` | Publik | `{"nama":"Sinta","email":"sinta@kampus.ac.id","password":"password123"}` |
| Login | `POST /auth/login` | Publik | `{"email":"mahasiswa@kantinkampus.test","password":"rahasia123"}` |
| Profil Aktif | `GET /auth/me` | Bearer | *(Tanpa body)* |
| List Menu | `GET /menus` | Publik | *(Opsional `?kategori=Minuman` atau `?search=teh`)* |
| Tambah Menu | `POST /menus` | Bearer | JSON atau `multipart/form-data` (+ file `foto`), mis. `{"nama":"Bakso Urat","harga":16000,"kategori":"Makanan","foto_url":"/uploads/soto-ayam.png","tersedia":true}` |
| Ubah Menu | `PUT /menus/{id}` | Bearer | JSON atau `multipart/form-data` (+ file `foto`), mis. `{"harga":17000,"tersedia":false}` |
| Hapus Menu | `DELETE /menus/{id}` | Bearer | *(Tanpa body)* |
| Unggah Foto | `POST /upload` | Bearer | `multipart/form-data` dengan field file `foto` (JPG/PNG/WEBP, maks 5 MB) |
| Akses Foto | `GET /uploads/{file}` | Publik | *(Mengambil file foto dummy / hasil upload untuk `Image.network()`)* |
| Buat Pesanan | `POST /orders` | Bearer | `{"nama_pemesan":"Andi","nomor_meja":4,"catatan":"Pedas","items":[{"menu_id":1,"jumlah":2}]}` |
| Riwayat Pesanan | `GET /orders` | Bearer | *(Tanpa body)* |

---

### Bagian A — Kode Awal (*Raw Page* Flutter Tanpa Koneksi Server)
Salin kode kerangka tampilan berikut ke `lib/pages/menu_praktikum_page.dart` dan tampilkan dari `MaterialApp(home: MenuPraktikumPage())`. Perhatikan bahwa halaman ini **belum memiliki kode `http` maupun koneksi server sama sekali**—tugas Anda adalah mengimplementasikan integrasi REST API secara bertahap sesuai urutan pada **Bagian B**.

```dart
// lib/pages/menu_praktikum_page.dart
import 'package:flutter/material.dart';

class MenuPraktikumPage extends StatefulWidget {
  const MenuPraktikumPage({super.key});

  @override
  State<MenuPraktikumPage> createState() => _MenuPraktikumPageState();
}

class _MenuPraktikumPageState extends State<MenuPraktikumPage> {
  String kategoriAktif = 'Semua';

  // Data sample sementara (hardcoded) sebelum dihubungkan ke API pada Tahap 2
  final List<Map<String, dynamic>> sampleMenus = [
    {
      'nama': 'Nasi Goreng Spesial',
      'harga': 15000,
      'kategori': 'Makanan',
      'deskripsi': 'Nasi goreng dengan telur mata sapi',
      'tersedia': true,
    },
    {
      'nama': 'Es Teh Manis',
      'harga': 5000,
      'kategori': 'Minuman',
      'deskripsi': 'Teh melati seduh segar dengan es batu',
      'tersedia': true,
    },
  ];

  // TODO Tahap 2: Ganti sampleMenus dengan baseUrl, isLoading, errorMessage, token, dan List<MenuFood> menus

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog KantinKampus'),
        actions: [
          IconButton(
            icon: const Icon(Icons.login),
            tooltip: 'Login',
            onPressed: () {
              // TODO Tahap 5: Buka dialog login & simpan Bearer Token
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat Ulang',
            onPressed: () {
              // TODO Tahap 2: Panggil fungsi fetchMenus()
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Baris tombol filter kategori
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: ['Semua', 'Makanan', 'Minuman'].map((kat) {
                final dipilih = kategoriAktif == kat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(kat),
                    selected: dipilih,
                    onSelected: (_) {
                      setState(() => kategoriAktif = kat);
                      // TODO Tahap 4: Muat ulang data berdasarkan kategoriAktif
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const Divider(height: 1),
          // Area konten utama (masih raw placeholder)
          Expanded(
            child: _buildBody(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO Tahap 5: Buka form tambah menu (POST /menus dengan Bearer Token)
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody() {
    // TODO Tahap 3: Tambahkan Loading, Error, Empty State, dan ubah sumber data ke List<MenuFood> + Image.network
    final filtered = kategoriAktif == 'Semua'
        ? sampleMenus
        : sampleMenus.where((m) => m['kategori'] == kategoriAktif).toList();

    return ListView.builder(
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final menu = filtered[index];
        final bool tersedia = menu['tersedia'] as bool;
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: const Icon(Icons.fastfood, color: Colors.orange),
            title: Text(menu['nama']),
            subtitle: Text('${menu['kategori']} • ${menu['deskripsi']}'),
            trailing: Text(
              'Rp${menu['harga']} (${tersedia ? 'Tersedia' : 'Habis'})',
              style: TextStyle(color: tersedia ? Colors.green : Colors.red),
            ),
          ),
        );
      },
    );
  }
}
```

---

### Bagian B — Urutan Implementasi (Kerjakan Secara Bertahap)

*Jalankan **`kantin-kampus-api.exe`** terlebih dahulu, lalu kembangkan `MenuPraktikumPage` di atas mengikuti urutan berikut:*

1. **Tahap 1 — Buat Model `MenuFood` (`lib/models/menu_food.dart`):**  
   Buat kelas `MenuFood` lengkap dengan field `id`, `nama`, `harga`, `kategori`, `deskripsi`, `fotoUrl`, dan `tersedia`, beserta `factory MenuFood.fromJson(...)` dan `toJson()`.
2. **Tahap 2 — Ambil Data Menu dari Server (`GET /menus`):**  
   Pada `_MenuPraktikumPageState`, impor `dart:convert` dan `package:http/http.dart`, deklarasikan `baseUrl`, `isLoading`, `errorMessage`, serta `List<MenuFood> menus = []`. Buat method `Future<void> fetchMenus()` dengan blok `try-catch`, periksa `response.statusCode == 200`, decode `body['data']`, lalu panggil `fetchMenus()` di dalam `initState()` dan pada tombol **Refresh**.
3. **Tahap 3 — Hubungkan State UI & Foto Menu (`Image.network`):**  
   Perbarui `_buildBody()` agar menangani 4 kondisi secara berurutan:
   - `isLoading == true` → tampilkan `CircularProgressIndicator`.
   - `errorMessage != null` → tampilkan pesan error + tombol **Coba Lagi**.
   - `menus.isEmpty` → tampilkan pesan daftar kosong.
   - Data tersedia → tampilkan `ListView.builder` berisi `Card` + `ListTile` dengan `Image.network('$baseUrl${menu.fotoUrl}')`, nama, harga, dan status `Tersedia`/`Habis`.
4. **Tahap 4 — Aktifkan Filter Kategori Dinamis (`GET /menus?kategori=...`):**  
   Tambahkan parameter opsional pada `fetchMenus()` sehingga saat `ChoiceChip` diklik:
   - `'Semua'` memanggil `GET /menus`
   - `'Makanan'` / `'Minuman'` memanggil `GET /menus?kategori=$kategoriAktif`.
5. **Tahap 5 — Login Bearer Token & Tambah Menu Terproteksi (`POST /auth/login` & `POST /menus`):**  
   Hubungkan tombol **Login** di `AppBar` ke dialog input `email` & `password` (coba akun demo `mahasiswa@kantinkampus.test` / `rahasia123`) untuk menyimpan `token` di state. Kemudian hubungkan `FloatingActionButton` (`+`) untuk mengirim menu baru ke `POST /menus` dengan header `'Authorization': 'Bearer $token'` (JSON atau `MultipartRequest` foto) lalu panggil ulang `fetchMenus()`.
6. **Tahap 6 — Lanjutan CRUD, Pesanan, & Uji Proteksi (`PUT`, `DELETE`, `POST /orders`, Register):**  
   - Tambahkan aksi **Ubah** (`PUT /menus/{id}`) dan **Hapus** (`DELETE /menus/{id}`) pada setiap kartu menu.
   - Tambahkan tombol **Pesan** yang mengirim `POST /orders` dan menampilkan total harga balasan server di `SnackBar`.
   - Sediakan dialog **Register** (`POST /auth/register`) yang menangani status `201` dan `409 Conflict`, serta satu tombol uji **"Kirim Tanpa Token"** untuk membuktikan server menolak dengan status `401 Unauthorized`.

---

## 7. Panduan Evaluasi, Target Output Visual, & Checklist Mandiri

### A. Uji Pemahaman & Baca Kode
1. Jelaskan dengan kata-kata sendiri perbedaan antara **Endpoint**, **Payload**, **JSON**, dan **Response Status Code** dalam komunikasi REST API.
2. Pada alamat `http://localhost:8080/menus?kategori=Minuman`, manakah bagian **Base URL**, **Endpoint**, dan **Query Parameter**? Lalu mengapa `POST /menus` memerlukan payload JSON sedangkan `GET /menus` tidak?
3. Apa perbedaan arti kelompok status code **`2xx`**, **`4xx`**, dan **`5xx`**? Berikan masing-masing satu contoh kasus munculnya kode **`201`**, **`401`**, dan **`404`** pada server `kantin-kampus-api.exe`.
4. Mengapa aplikasi Flutter di Android Emulator harus memakai `http://10.0.2.2:8080` alih-alih `http://localhost:8080`?
5. Jelaskan perbedaan fungsi `jsonDecode()` dan `jsonEncode()` saat berkomunikasi dengan REST API.
6. Temukan kesalahan pada potongan kode berikut yang memanggil endpoint `POST /menus` pada `kantin-kampus-api.exe`:
   ```dart
   Future<void> tambahMenu(String token) async {
     final response = await http.post(
       Uri.parse('http://localhost:8080/menus'),
       headers: {
         'Authorization': token,
       },
       body: {'nama': 'Es Jeruk', 'harga': 6000},
     );
     if (response.statusCode == 200) {
       print('Berhasil!');
     }
   }
   ```
   *(Petunjuk: periksa format header `Authorization`, `Content-Type`, pengkodean `body`, dan status code sukses pembuatan data baru).*

### B. Target Output Visual Aplikasi & Log Server
```text
--- TARGET TAMPILAN MENU CATALOG (GET /menus -> 200 OK) ---
+--------------------------------------------------+
| Katalog KantinKampus (API)             [Refresh] |
+--------------------------------------------------+
| [Semua]  [Makanan]  [Minuman]                    |
+--------------------------------------------------+
| Nasi Goreng Spesial                    Rp15000   |
| Makanan • Nasi goreng dengan telur...  Tersedia  |
+--------------------------------------------------+
| Mie Ayam Bakso                         Rp14000   |
| Makanan • Mie kenyal dengan topping... Tersedia  |
+--------------------------------------------------+
| Kopi Susu Gula Aren                    Rp12000   |
| Minuman • Espresso dengan susu segar.. Habis     |
+--------------------------------------------------+

--- LOG TERMINAL SERVER GO SAAT PRAKTIKUM ---
[GET] /menus -> 200 (1ms)
[POST] /auth/login -> 200 (64ms)
[POST] /menus -> 401 (0ms)    <-- Uji tanpa Bearer token
[POST] /menus -> 201 (4ms)    <-- Uji dengan Bearer token valid
[POST] /orders -> 201 (5ms)
```

### C. Checklist Kesiapan Teknis (*Minimum Viable Output* P11)
- [ ] Berhasil menjalankan `kantin-kampus-api.exe` dan melihat respons JSON di `http://localhost:8080/menus`.
- [ ] Berhasil mengambil daftar menu lewat `http.get()` dan mengubahnya menjadi `List<MenuFood>` memakai `MenuFood.fromJson()`.
- [ ] Berhasil menampilkan *Loading*, *Error*, dan *Empty State* dengan aman menggunakan `try-catch`.
- [ ] Berhasil melakukan login (`POST /auth/login`), menyimpan `token`, dan mengirimkannya pada header `Authorization: Bearer <token>` untuk `POST /menus`, `PUT /menus/{id}`, `DELETE /menus/{id}`, maupun `POST /orders`.

---

## 8. Ringkasan Cepat & Refleksi Pemahaman

### Ringkasan Cepat Modul 11

| Topik | Pola Kode Inti | Catatan Penting |
| :--- | :--- | :--- |
| **GET Request** | `final res = await http.get(Uri.parse('$baseUrl/menus'));` | Periksa `res.statusCode == 200` sebelum `jsonDecode`. |
| **Parsing Wrapper** | `final list = jsonDecode(res.body)['data'];` | Backend membungkus data di dalam properti `'data'`. |
| **POST + Bearer** | `headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer $token'}` | Wajib untuk `POST`/`PUT`/`DELETE /menus` dan `/orders`. |
| **JSON Encode** | `body: jsonEncode({'nama': 'Bakso', 'harga': 15000})` | Ubah `Map` menjadi String JSON sebelum dikirim. |

### Refleksi Pemahaman
1. Mengapa pada Langkah 4.4 kita masih menaruh kode `http.get(...)` langsung di dalam file halaman UI (`MenuApiPage`), dan masalah apa yang akan muncul jika aplikasi sudah punya 10 halaman yang semuanya butuh token dan URL server yang sama?
2. Pada **Modul 12 (Layered Architecture & Authentication)**, kita akan memisahkan logika HTTP, konversi JSON, penyimpanan token sesi, dan tampilan UI ke dalam lapisan terpisah (**`UI → Provider → Repository → Service → API`**) agar kode bersih dan mudah dirawat.
