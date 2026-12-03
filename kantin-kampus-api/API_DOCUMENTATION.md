# Dokumentasi Lengkap API KantinKampus (`kantin-kampus-api`)

Dokumentasi referensi resmi untuk **KantinKampus Practice API** berbasis **Go (`net/http`) + SQLite (`modernc.org/sqlite`)**. Dokumen ini disusun sebagai panduan lengkap bagi pengajar dan mahasiswa dalam menguji, memahami, serta mengintegrasikan seluruh endpoint ke aplikasi Flutter/Dart maupun klien HTTP lainnya (Postman, Thunder Client, PowerShell, dan cURL).

---

## 1. Informasi Server & Menjalankan Aplikasi

### A. Menjalankan File Executable (`.exe`)
Siswa cukup menyalin dan menjalankan satu berkas **`kantin-kampus-api.exe`** (tidak perlu menginstal Go maupun server database):

```powershell
# Jalankan dengan pengaturan default (Port 8080, DB & uploads otomatis dibuat di folder yang sama)
.\kantin-kampus-api.exe

# Opsi kustomisasi port, lokasi file DB SQLite, dan folder foto
.\kantin-kampus-api.exe -port 9000 -db data_latihan.db -uploads foto_menu
```

| Flag CLI | Env Variable | Default | Keterangan |
| :--- | :--- | :--- | :--- |
| `-port` | `PORT` | `8080` | Port HTTP server |
| `-db` | — | `<folder_exe>\kantin_kampus.db` | Lokasi file database SQLite |
| `-uploads` | — | `<folder_exe>\uploads` | Lokasi penyimpanan foto menu |

### B. Inisialisasi Otomatis Saat Startup
Setiap kali dijalankan, sistem melakukan pemeriksaan otomatis:
1. Memeriksa keberadaan berkas database SQLite; jika belum ada, otomatis membuat file database beserta tabel `users`, `tokens`, `menus`, dan `orders`.
2. Memeriksa folder `uploads/`; jika foto dummy belum tersedia, otomatis mengekstrak **6 foto menu dummy PNG** yang tertanam di dalam `.exe`.
3. Jika tabel masih kosong, otomatis mengisi **1 akun demo** dan **6 data menu awal**.

### C. Base URL Berdasarkan Perangkat Pengujian

| Lingkungan Pengujian | Base URL | Catatan |
| :--- | :--- | :--- |
| **Browser / PowerShell / Flutter Web / Windows** | `http://localhost:8080` | Akses langsung di komputer lokal |
| **Android Emulator** | `http://10.0.2.2:8080` | IP alias khusus emulator menuju `localhost` komputer host |
| **HP Android Fisik (1 Jaringan Wi-Fi)** | `http://<IP-LAN-Laptop>:8080` | Gunakan IP yang tercetak pada baris `HP Fisik (1 WiFi)` di banner server |

> [!NOTE]
> **Izin Jaringan Android (`AndroidManifest.xml`):** Pastikan aplikasi Flutter Android memiliki `<uses-permission android:name="android.permission.INTERNET" />` dan `android:usesCleartextTraffic="true"` pada tag `<application>` agar koneksi `http://` lokal tidak diblokir oleh sistem Android.

---

## 2. Standar Format Response, CORS, & Status Code

### A. Format Pembungkus JSON (*Response Wrapper*)
Seluruh endpoint JSON mengembalikan struktur yang konsisten:

```json
// Sukses
{
  "success": true,
  "message": "Pesan ringkas hasil operasi",
  "data": { ... } // Bisa berupa Object, Array, atau dihilangkan jika null
}

// Gagal / Error
{
  "success": false,
  "message": "Penjelasan penyebab kesalahan"
}
```

### B. Dukungan CORS
Server mengaktifkan header CORS untuk seluruh origin:
- `Access-Control-Allow-Origin: *`
- `Access-Control-Allow-Methods: GET, POST, PUT, PATCH, DELETE, OPTIONS`
- `Access-Control-Allow-Headers: Content-Type, Authorization, Accept`

### C. Daftar HTTP Status Code

| Status Code | Arti | Penyebab Umum |
| :--- | :--- | :--- |
| **`200 OK`** | Berhasil | `GET`, `PUT`, `DELETE`, `POST /auth/login`, atau `POST /auth/logout` sukses. |
| **`201 Created`** | Data Terbuat | `POST /auth/register`, `POST /menus`, `POST /upload`, atau `POST /orders` sukses. |
| **`400 Bad Request`** | Input Tidak Valid | Format JSON rusak, field wajib kosong, tipe file foto ditolak, atau stok habis. |
| **`401 Unauthorized`** | Belum/Gagal Autentikasi | Header `Authorization: Bearer <token>` kosong/salah, token kedaluwarsa/logout, atau email/password login salah. |
| **`404 Not Found`** | Tidak Ditemukan | Endpoint salah ketik atau ID menu pada `/menus/{id}` / `menu_id` order tidak ada. |
| **`409 Conflict`** | Konflik Data | Email yang didaftarkan pada `POST /auth/register` sudah terpakai. |
| **`500 Internal Server Error`** | Kesalahan Server | Terjadi kegagalan internal pada server atau SQLite. |

---

## 3. Ringkasan Seluruh Endpoint

| Kategori | Method & Endpoint | Proteksi Auth | Ringkasan Fungsi |
| :--- | :--- | :--- | :--- |
| **System** | `GET /` atau `GET /health` | Publik | Cek status server & daftar endpoint |
| **Auth** | `POST /auth/register` | Publik | Mendaftarkan akun mahasiswa baru & langsung dapat token |
| **Auth** | `POST /auth/login` | Publik | Login email & password untuk mendapat Bearer Token |
| **Auth** | `GET /auth/me` | **Bearer Token** | Mengambil data profil akun dari token yang aktif |
| **Auth** | `POST /auth/logout` | **Bearer Token** | Mencabut (*revoke*) token aktif dari SQLite |
| **Menu** | `GET /menus` | Publik | Mengambil daftar menu *(dukung `?kategori`, `?search`, `?tersedia`)* |
| **Menu** | `GET /menus/{id}` | Publik | Mengambil detail 1 menu berdasarkan `id` |
| **Menu** | `POST /menus` | **Bearer Token** | Menambah menu baru *(JSON atau `multipart/form-data` + foto)* |
| **Menu** | `PUT /menus/{id}` | **Bearer Token** | Memperbarui menu *(JSON atau `multipart/form-data` + foto)* |
| **Menu** | `DELETE /menus/{id}` | **Bearer Token** | Menghapus menu berdasarkan `id` |
| **Media** | `POST /upload` | **Bearer Token** | Mengunggah file foto terpisah (field `foto`, maks 5 MB) |
| **Media** | `GET /uploads/{file}` | Publik | Mengakses file gambar statis (dummy maupun hasil upload) |
| **Order** | `GET /orders` | **Bearer Token** | Mengambil riwayat pesanan milik user yang sedang login |
| **Order** | `POST /orders` | **Bearer Token** | Membuat pesanan baru & menghitung `total_harga` di server |

---

## 4. Dokumentasi Detail Per Endpoint

### 4.1. System & Health Check

#### `GET /` atau `GET /health`
- **Auth:** Publik
- **Fungsi:** Memastikan server berjalan dan melihat daftar endpoint yang tersedia.
- **Contoh Response (`200 OK`):**
```json
{
  "success": true,
  "service": "KantinKampus Practice API (Go + SQLite)",
  "version": "1.1.0",
  "time": "2026-12-02T08:00:00Z",
  "endpoints": {
    "GET /menus": "Lihat semua menu (?kategori, ?search, ?tersedia)",
    "POST /auth/login": "Login & dapatkan Bearer token"
  }
}
```

---

### 4.2. Autentikasi & Proteksi Bearer Token

> **Akun Demo Bawaan:**  
> Email: `mahasiswa@kantinkampus.test` | Password: `rahasia123`  
> Masa berlaku token sesi: **24 jam** sejak login/register, dan tersimpan di tabel `tokens` SQLite (tetap aktif meski server di-restart sampai masa berlaku habis atau melakukan logout).

#### `POST /auth/register`
- **Auth:** Publik
- **Headers:** `Content-Type: application/json`
- **Request Body:**
```json
{
  "nama": "Sinta Dewi",
  "email": "sinta@kampus.ac.id",
  "password": "password123"
}
```
- **Validasi:** `nama` wajib diisi, `email` wajib valid mengandung `@` dan belum terdaftar, `password` minimal `6` karakter.
- **Response Sukses (`201 Created`):**
```json
{
  "success": true,
  "message": "Registrasi berhasil",
  "data": {
    "token": "9f8e7d6c5b4a...",
    "token_type": "Bearer",
    "expires_at": "2026-12-03T08:00:00Z",
    "user": {
      "id": 2,
      "nama": "Sinta Dewi",
      "email": "sinta@kampus.ac.id",
      "role": "mahasiswa",
      "created_at": "2026-12-02T08:00:00Z"
    }
  }
}
```
- **Kemungkinan Error:** `400 Bad Request` (field kurang/password < 6 karakter), `409 Conflict` (`"Email sudah terdaftar, silakan gunakan email lain atau login"`).

#### `POST /auth/login`
- **Auth:** Publik
- **Headers:** `Content-Type: application/json`
- **Request Body:**
```json
{
  "email": "mahasiswa@kantinkampus.test",
  "password": "rahasia123"
}
```
- **Response Sukses (`200 OK`):**
```json
{
  "success": true,
  "message": "Login berhasil",
  "data": {
    "token": "a1b2c3d4e5f6...",
    "token_type": "Bearer",
    "expires_at": "2026-12-03T08:00:00Z",
    "user": {
      "id": 1,
      "nama": "Mahasiswa Demo",
      "email": "mahasiswa@kantinkampus.test",
      "role": "mahasiswa",
      "created_at": "2026-12-02T07:50:00Z"
    }
  }
}
```
- **Kemungkinan Error:** `400 Bad Request` (JSON tidak valid / field kosong), `401 Unauthorized` (`"Email atau password salah"`).

#### `GET /auth/me`
- **Auth:** **Wajib Bearer Token** (`Authorization: Bearer <token>`)
- **Response Sukses (`200 OK`):**
```json
{
  "success": true,
  "message": "Profil pengguna aktif",
  "data": {
    "id": 1,
    "nama": "Mahasiswa Demo",
    "email": "mahasiswa@kantinkampus.test",
    "role": "mahasiswa",
    "created_at": "2026-12-02T07:50:00Z"
  }
}
```
- **Kemungkinan Error:** `401 Unauthorized` (header kosong, format bukan `Bearer <token>`, token tidak valid/kedaluwarsa).

#### `POST /auth/logout`
- **Auth:** **Wajib Bearer Token** (`Authorization: Bearer <token>`)
- **Request Body:** *(Kosong)*
- **Response Sukses (`200 OK`):**
```json
{
  "success": true,
  "message": "Logout berhasil, token telah dicabut"
}
```
*(Setelah logout berhasil, token tersebut langsung ditolak dengan status `401` pada request berikutnya).*

---

### 4.3. CRUD Katalog Menu (`/menus`)

#### Data Menu Dummy Bawaan (Otomatis Tersedia)
| `id` | `nama` | `kategori` | `harga` | `tersedia` | `foto_url` |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `1` | `Nasi Goreng Spesial` | `Makanan` | `15000` | `true` | `/uploads/nasi-goreng.png` |
| `2` | `Mie Ayam Bakso` | `Makanan` | `14000` | `true` | `/uploads/mie-ayam.png` |
| `3` | `Ayam Geprek Sambal Matah` | `Makanan` | `18000` | `true` | `/uploads/ayam-geprek.png` |
| `4` | `Soto Ayam Lamongan` | `Makanan` | `15000` | `true` | `/uploads/soto-ayam.png` |
| `5` | `Es Teh Manis` | `Minuman` | `5000` | `true` | `/uploads/es-teh.png` |
| `6` | `Kopi Susu Gula Aren` | `Minuman` | `12000` | `false` | `/uploads/kopi-susu.png` |

#### `GET /menus`
- **Auth:** Publik
- **Query Parameter Opsional:**
  - `?kategori=Makanan` atau `?kategori=Minuman` *(case-insensitive)*
  - `?search=nasi` *(mencari substring pada `nama`, case-insensitive)*
  - `?tersedia=true` atau `?tersedia=false` *(juga menerima `1` / `0`)*
  - Contoh kombinasi: `GET /menus?kategori=Makanan&tersedia=true&search=ayam`
- **Response Sukses (`200 OK`):**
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
      "tersedia": true,
      "created_at": "2026-12-02T07:50:00Z",
      "updated_at": "2026-12-02T07:50:00Z"
    }
  ]
}
```

#### `GET /menus/{id}`
- **Auth:** Publik
- **Response Sukses (`200 OK`):** Mengembalikan 1 objek `Menu` di dalam `"data"`.
- **Kemungkinan Error:** `400 Bad Request` (ID bukan angka positif), `404 Not Found` (`"Menu tidak ditemukan"`).

#### `POST /menus`
- **Auth:** **Wajib Bearer Token** (`Authorization: Bearer <token>`)
- **Mendukung 2 Format Request:**
  1. **Mode JSON (`Content-Type: application/json`):**
     ```json
     {
       "nama": "Bakso Urat",
       "harga": 16000,
       "kategori": "Makanan",
       "deskripsi": "Bakso daging sapi kuah kaldu",
       "foto_url": "/uploads/soto-ayam.png",
       "tersedia": true
     }
     ```
  2. **Mode Multipart + Foto (`Content-Type: multipart/form-data`):**
     - Field teks: `nama` *(wajib)*, `harga` *(wajib, angka > 0)*, `kategori` *(opsional, default `"Makanan"`)*, `deskripsi`, `tersedia` (`"true"`/`"false"`/`"1"`/`"0"`, default `true`), `foto_url` *(opsional jika tidak unggah file)*.
     - Field file: `foto` *(atau fallback `file` / `image`)* — jika dikirim, file disimpan otomatis ke `uploads/` dan `foto_url` terisi `/uploads/menu_<ts>_<hex>.<ext>`.
- **Response Sukses (`201 Created`):** Mengembalikan objek `Menu` yang baru tersimpan.
- **Kemungkinan Error:** `400 Bad Request` (`nama` kosong, `harga <= 0`, atau format file foto tidak valid), `401 Unauthorized`.

#### `PUT /menus/{id}`
- **Auth:** **Wajib Bearer Token** (`Authorization: Bearer <token>`)
- **Mendukung 2 Format Request:** `application/json` maupun `multipart/form-data` (seperti `POST /menus`).
- **Sifat Pembaruan:** *Partial-friendly* — cukup kirim field yang ingin diubah (misal hanya `harga` dan `tersedia`, atau ganti file `foto` saja).
- **Contoh Payload JSON:**
```json
{
  "harga": 17500,
  "tersedia": false
}
```
- **Response Sukses (`200 OK`):** Mengembalikan objek `Menu` terbaru di `"data"`.
- **Kemungkinan Error:** `400 Bad Request`, `401 Unauthorized`, `404 Not Found`.

#### `DELETE /menus/{id}`
- **Auth:** **Wajib Bearer Token** (`Authorization: Bearer <token>`)
- **Response Sukses (`200 OK`):**
```json
{
  "success": true,
  "message": "Menu berhasil dihapus",
  "data": {
    "deleted_id": 7
  }
}
```
- **Kemungkinan Error:** `400 Bad Request`, `401 Unauthorized`, `404 Not Found`.

---

### 4.4. Unggah & Akses Foto Menu (`/upload` & `/uploads/*`)

#### `POST /upload`
- **Auth:** **Wajib Bearer Token** (`Authorization: Bearer <token>`)
- **Headers:** `Content-Type: multipart/form-data`
- **Form Field File:** `foto` *(juga menerima nama field `file` atau `image`)*
- **Aturan Validasi:**
  - Ukuran maksimal: **5 MB**
  - Tipe konten yang diizinkan (diverifikasi dari isi byte header file): **JPEG (`.jpg`)**, **PNG (`.png`)**, **WEBP (`.webp`)**, **GIF (`.gif`)**.
- **Response Sukses (`201 Created`):**
```json
{
  "success": true,
  "message": "Foto berhasil diunggah",
  "data": {
    "filename": "menu_1796200000_a1b2c3d4e5f6.png",
    "foto_url": "/uploads/menu_1796200000_a1b2c3d4e5f6.png",
    "full_url": "http://localhost:8080/uploads/menu_1796200000_a1b2c3d4e5f6.png"
  }
}
```
- **Kemungkinan Error:** `400 Bad Request` (field `foto` tidak ada, ukuran > 5 MB, atau bukan file gambar valid), `401 Unauthorized`.

#### `GET /uploads/{filename}`
- **Auth:** Publik
- **Fungsi:** Mengunduh/menampilkan file gambar statis di widget Flutter `Image.network('$baseUrl${menu.fotoUrl}')`.
- **Contoh URL:** `http://localhost:8080/uploads/nasi-goreng.png`

---

### 4.5. Pesanan / Orders (`/orders`)

#### `POST /orders`
- **Auth:** **Wajib Bearer Token** (`Authorization: Bearer <token>`)
- **Headers:** `Content-Type: application/json`
- **Request Body:**
```json
{
  "nama_pemesan": "Andi Pratama",
  "nomor_meja": 12,
  "catatan": "Sambal dipisah",
  "items": [
    { "menu_id": 1, "jumlah": 2 },
    { "menu_id": 5, "jumlah": 1 }
  ]
}
```
- **Perilaku Server:**
  - Jika `nama_pemesan` dikosongkan, otomatis diisi nama akun user yang login.
  - Untuk setiap item yang memiliki `menu_id > 0`, server memeriksa keberadaan menu dan status `tersedia` di SQLite, lalu mengambil `nama` & `harga` resmi dari database untuk menghitung `total_harga` secara aman.
  - Status awal pesanan otomatis bernilai `"diproses"`.
- **Response Sukses (`201 Created`):**
```json
{
  "success": true,
  "message": "Pesanan berhasil dibuat",
  "data": {
    "id": 1,
    "user_id": 1,
    "nama_pemesan": "Andi Pratama",
    "nomor_meja": 12,
    "catatan": "Sambal dipisah",
    "items": [
      { "menu_id": 1, "nama": "Nasi Goreng Spesial", "harga": 15000, "jumlah": 2 },
      { "menu_id": 5, "nama": "Es Teh Manis", "harga": 5000, "jumlah": 1 }
    ],
    "total_harga": 35000,
    "status": "diproses",
    "created_at": "2026-12-02T08:05:00Z"
  }
}
```
- **Kemungkinan Error:** `400 Bad Request` (`nomor_meja <= 0`, `items` kosong, `jumlah <= 0`, atau menu yang dipesan berstatus `tersedia == false`), `401 Unauthorized`, `404 Not Found` (`menu_id` tidak ditemukan).

#### `GET /orders`
- **Auth:** **Wajib Bearer Token** (`Authorization: Bearer <token>`)
- **Fungsi:** Mengembalikan daftar riwayat pesanan milik pengguna yang sedang login (`ORDER BY id DESC`).
- **Response Sukses (`200 OK`):** Array objek `Order` di dalam `"data"`.

---

## 5. Contoh Pengujian Lengkap (PowerShell, cURL, & Flutter/Dart)

### A. Pengujian via PowerShell (Windows)
```powershell
# 1. Cek daftar menu publik
Invoke-RestMethod -Uri "http://localhost:8080/menus" -Method GET

# 2. Login dan simpan Bearer token
$login = Invoke-RestMethod -Uri "http://localhost:8080/auth/login" `
  -Method POST `
  -ContentType "application/json" `
  -Body '{"email":"mahasiswa@kantinkampus.test","password":"rahasia123"}'
$token = $login.data.token

# 3. Unggah file foto (POST /upload) dengan Bearer token
$uploadRes = Invoke-RestMethod -Uri "http://localhost:8080/upload" `
  -Method POST `
  -Headers @{ Authorization = "Bearer $token" } `
  -Form @{ foto = Get-Item "C:\path\ke\gambar.png" }
$fotoUrl = $uploadRes.data.foto_url

# 4. Tambah menu baru dengan foto_url hasil upload
Invoke-RestMethod -Uri "http://localhost:8080/menus" `
  -Method POST `
  -Headers @{ Authorization = "Bearer $token" } `
  -ContentType "application/json" `
  -Body (@{
    nama = "Bakso Mercon"
    harga = 17000
    kategori = "Makanan"
    deskripsi = "Bakso isi cabai rawit"
    foto_url = $fotoUrl
    tersedia = $true
  } | ConvertTo-Json)

# 5. Buat pesanan (POST /orders)
Invoke-RestMethod -Uri "http://localhost:8080/orders" `
  -Method POST `
  -Headers @{ Authorization = "Bearer $token" } `
  -ContentType "application/json" `
  -Body '{"nama_pemesan":"Andi","nomor_meja":3,"catatan":"Tanpa bawang","items":[{"menu_id":1,"jumlah":2}]}'
```

### B. Pengujian via cURL
```bash
# 1. Login
curl -X POST http://localhost:8080/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"mahasiswa@kantinkampus.test","password":"rahasia123"}'

# 2. Tambah menu + foto sekaligus (multipart/form-data)
curl -X POST http://localhost:8080/menus \
  -H "Authorization: Bearer <TOKEN_ANDA>" \
  -F "nama=Nasi Uduk" \
  -F "harga=13000" \
  -F "kategori=Makanan" \
  -F "tersedia=true" \
  -F "foto=@nasi_uduk.jpg"

# 3. Update menu
curl -X PUT http://localhost:8080/menus/1 \
  -H "Authorization: Bearer <TOKEN_ANDA>" \
  -H "Content-Type: application/json" \
  -d '{"harga":16000}'

# 4. Hapus menu
curl -X DELETE http://localhost:8080/menus/7 \
  -H "Authorization: Bearer <TOKEN_ANDA>"
```

### C. Ringkasan Pola Integrasi di Flutter (`package:http`)
```dart
// Contoh lengkap helper PUT, DELETE, dan POST /upload di Dart/Flutter
import 'dart:convert';
import 'package:http/http.dart' as http;

const String baseUrl = 'http://localhost:8080';

Future<String> uploadFotoMenu(String token, String filePath) async {
  final req = http.MultipartRequest('POST', Uri.parse('$baseUrl/upload'));
  req.headers['Authorization'] = 'Bearer $token';
  req.files.add(await http.MultipartFile.fromPath('foto', filePath));

  final streamed = await req.send();
  final body = await streamed.stream.bytesToString();
  final decoded = jsonDecode(body);
  if (streamed.statusCode != 201) {
    throw Exception(decoded['message'] ?? 'Gagal upload foto');
  }
  return decoded['data']['foto_url'] as String;
}

Future<void> updateMenu(String token, int id, int hargaBaru, bool tersedia) async {
  final res = await http.put(
    Uri.parse('$baseUrl/menus/$id'),
    headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    },
    body: jsonEncode({'harga': hargaBaru, 'tersedia': tersedia}),
  );
  if (res.statusCode != 200) {
    throw Exception('Gagal update menu: ${res.body}');
  }
}

Future<void> hapusMenu(String token, int id) async {
  final res = await http.delete(
    Uri.parse('$baseUrl/menus/$id'),
    headers: {'Authorization': 'Bearer $token'},
  );
  if (res.statusCode != 200) {
    throw Exception('Gagal hapus menu: ${res.body}');
  }
}
```
