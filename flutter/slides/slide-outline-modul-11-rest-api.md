# Outline Slide Presentasi — Modul 11: Fondasi REST API, JSON, & Integrasi HTTP di Flutter

**Mata Kuliah:** Pemrograman Mobile (Flutter & Dart) — Pertemuan 11  
**Durasi Sesi Konsep:** ±45–60 Menit *(sebelum sesi demo Dart Console & praktikum Flutter)*  
**Studi Kasus Berkelanjutan:** `KantinKampus` (`kantin-kampus-api.exe` — Go + SQLite)  
**Target Slide:** **12 Slide Inti** *(ringkas, visual, dan siap dipindahkan ke Google Slides / PowerPoint)*

---

## Slide 1 — Judul & Peta Pertemuan 11
- **Judul Utama:** REST API, JSON, & Integrasi HTTP di Flutter
- **Subjudul:** Menghubungkan Aplikasi Mobile ke Server dan Database Nyata (`KantinKampus`)
- **3 Target Penguasaan Konsep Hari Ini:**
  1. Memahami apa itu **REST API**, **Endpoint**, **Payload**, **JSON**, dan **Response Code**.
  2. Menguji endpoint backend nyata (`kantin-kampus-api.exe`) via Browser & Dart Console.
  3. Menghubungkan *Raw Page* Flutter (`sampleMenus`) ke API melalui **Model `MenuFood`** dan **`package:http`**.

---

## Slide 2 — Mengapa Aplikasi Mobile Tidak Cukup Memakai Data *Hardcoded*?
- **Judul Utama:** Dari Data Lokal Statis Menuju Server Terpusat
- **Perbandingan 2 Sisi (2 Kolom):**
  - **Tanpa API (*Hardcoded* di Flutter):**
    - Daftar menu ditulis manual di dalam kode Dart.
    - Harga berubah atau ada menu baru → kode harus diedit, di-*build*, dan di-*update* semua pengguna.
  - **Dengan API (*Client–Server*):**
    - Data disimpan terpusat di database server (`kantin_kampus.db`).
    - Admin mengubah data di server → seluruh aplikasi Flutter otomatis menerima data terbaru.
- **Catatan Penting (*Keamanan*):** Aplikasi HP pengguna **dilarang** mengakses file database server secara langsung; komunikasi wajib melalui gerbang API.

---

## Slide 3 — Definisi API & REST API
- **Judul Utama:** Apa Itu API dan REST API?
- **Definisi Singkat (2 Blok):**
  - **API (*Application Programming Interface*):** Kumpulan aturan dan antarmuka yang menjadi jembatan komunikasi antar dua perangkat lunak agar dapat bertukar data tanpa membuka isi kode internalnya.
  - **REST API (*Representational State Transfer API*):** Gaya arsitektur API berbasis protokol **HTTP** dengan aturan:
    1. **Client–Server:** UI (Flutter) terpisah dari penyimpanan data (SQLite Server).
    2. **Stateless:** Setiap *request* membawa informasi lengkap (URL, payload, *Bearer Token*) tanpa bergantung pada memori sesi layar.
    3. **Resource-Based & JSON:** Data diwakili sebagai *resource* (`/menus`, `/orders`) dan bertukar data dalam format **JSON**.
- **Visual Analogi Restoran (3 Ikon):**
  `Pembeli (Aplikasi Flutter)` ⇄ `Pelayan (REST API)` ⇄ `Dapur (Database SQLite)`

---

## Slide 4 — Arsitektur Komunikasi *Client–Server* `KantinKampus`
- **Judul Utama:** Alur *Request* dan *Response* antara Flutter dan Backend Go
- **Diagram Visual Tengah:**
  ```text
  [Aplikasi Flutter]  ──(1) HTTP Request: Method + Endpoint + Header + Payload──►  [kantin-kampus-api.exe]
      (Client)                                                                            │
                      ◄─(2) HTTP Response: Status Code + JSON Body───────────────   [Database SQLite]
                                                                                     (+ Foto /uploads/)
  ```
- **3 Peran Utama:**
  - **Client (Flutter):** Mengirim permintaan, menunggu jaringan, membaca JSON, memperbarui tampilan.
  - **REST API (Server Go):** Memvalidasi izin (*Bearer Token*), memproses logika, menyusun balasan JSON.
  - **Database (SQLite):** Menyimpan data akun, menu, foto, dan pesanan secara persisten.

---

## Slide 5 — Anatomi URL & Endpoint
- **Judul Utama:** Mengenal *Base URL*, *Endpoint*, *Path Parameter*, & *Query Parameter*
- **Diagram Bedah URL (Highlight Warna per Bagian):**
  ```text
  http://localhost:8080  /menus/1  ?kategori=Makanan
  └─────────┬─────────┘  └───┬──┘  └───────┬───────┘
        Base URL          Endpoint     Query Parameter
                      (+ Path Param)
  ```
- **4 Istilah Kunci:**
  1. **Base URL:** Alamat dasar server (`http://localhost:8080` atau `http://10.0.2.2:8080` di Emulator).
  2. **Endpoint (Path):** Alamat layanan/sumber daya spesifik (`/menus`, `/auth/login`, `/orders`).
  3. **Path Parameter (`/menus/1`):** Menunjuk 1 data spesifik berdasarkan ID.
  4. **Query Parameter (`?kategori=Makanan&tersedia=true`):** Opsi penyaring/pencarian data di belakang tanda `?`.

---

## Slide 6 — HTTP Method & Request Header
- **Judul Utama:** Menentukan Aksi (CRUD) dan Identitas Permintaan
- **Tabel Ringkas HTTP Method:**
  | Method | Operasi | Contoh | Pakai Payload? |
  | :--- | :--- | :--- | :--- |
  | `GET` | Baca data | `GET /menus` | Tidak |
  | `POST` | Buat / kirim data baru | `POST /menus`, `POST /auth/login` | **Ya** |
  | `PUT` | Perbarui data | `PUT /menus/1` | **Ya** |
  | `DELETE` | Hapus data | `DELETE /menus/1` | Tidak |
- **2 Header Wajib Diketahui:**
  - `'Content-Type': 'application/json'` → Memberi tahu server bahwa isi kiriman berupa JSON.
  - `'Authorization': 'Bearer <token>'` → Kartu akses resmi agar endpoint terproteksi tidak menolak permintaan.

---

## Slide 7 — Apa Itu *Payload* (*Request Body*)?
- **Judul Utama:** Muatan Data yang Dikirim Client ke Server
- **Konsep Inti:**
  - **Endpoint** adalah *alamat tujuan* (`POST /menus`).
  - **Payload** adalah *isi paket data* yang dikirim di dalam `body` saat `POST` atau `PUT`.
- **2 Bentuk Payload yang Didukung Backend Latihan:**
  1. **JSON Payload (`application/json`):** Teks terstruktur untuk data login, tambah/ubah menu, dan checkout order.
     ```json
     {"nama": "Bakso Urat", "harga": 16000, "kategori": "Makanan", "tersedia": true}
     ```
  2. **Multipart Payload (`multipart/form-data`):** Dipakai ketika mengirim **data teks + file foto** sekaligus (misalnya unggah foto menu ke `POST /upload` atau `POST /menus`).

---

## Slide 8 — Mengenal Format JSON (*JavaScript Object Notation*)
- **Judul Utama:** Bahasa Pertukaran Data Lintas Platform
- **Mengapa JSON?** Teks ringan, mudah dibaca manusia, dan dipahami baik oleh server **Go** maupun client **Flutter/Dart**.
- **Aturan Emas Sintaks JSON:**
  - Kunci (*key*) dan teks (*string*) **wajib kutip ganda (`"..."`)**.
  - Tidak boleh ada koma di elemen terakhir (*no trailing comma*).
- **2 Struktur JSON & Padanannya di Dart (2 Kolom):**
  - **JSON Object `{ ... }`** → **`Map<String, dynamic>`** (1 data berlabel, mis. 1 menu).
  - **JSON Array `[ ... ]`** → **`List<dynamic>`** (kumpulan banyak item).
- **Pola *Wrapper* Server `KantinKampus`:** `{"success": true, "message": "...", "data": [...]}` *(data utama berada di dalam key `"data"`)*.

---

## Slide 9 — HTTP Response & *Status Code* (`2xx`, `4xx`, `5xx`)
- **Judul Utama:** Membaca Kode Jawaban Server Sebelum Mengolah Data
- **Anatomi Response:** `HTTP Response = Status Code (3 digit) + Response Body (JSON)`
- **3 Kelompok Angka Status Code:**
  - **`2xx` (Sukses):** Permintaan berhasil diproses.
    - **`200 OK`** (`GET`, `PUT`, `DELETE`, `Login`) | **`201 Created`** (`Register`, `Tambah Menu`, `Buat Order`)
  - **`4xx` (Kesalahan Client):** Permintaan dari aplikasi perlu diperbaiki.
    - **`400 Bad Request`** (JSON/field salah) | **`401 Unauthorized`** (Tanpa/salah Bearer Token) | **`404 Not Found`** (URL/ID tidak ada) | **`409 Conflict`** (Email sudah terdaftar)
  - **`5xx` (Kesalahan Server):** Permintaan client benar, tetapi server mengalami gangguan internal (`500`).
- **Aturan Penting:** Selalu periksa `response.statusCode` sebelum memanggil `jsonDecode()`.

---

## Slide 10 — Jembatan Kode: `jsonDecode`, `jsonEncode`, & Model Dart
- **Judul Utama:** Mengubah JSON Mentah Menjadi Objek Dart yang Aman
- **Diagram Transformasi Data:**
  ```text
  [JSON String]  ── jsonDecode() ──►  [Map / List]  ── MenuFood.fromJson() ──►  [List<MenuFood>]
  [MenuFood]     ── toJson()     ──►  [Map]         ── jsonEncode()        ──►  [JSON String]
  ```
- **Mengapa Wajib Pakai Kelas Model (`MenuFood`)?**
  - Mengakses `item['hagra']` dengan `Map` tidak terdeteksi error saat kompilasi.
  - Dengan model `MenuFood`, nama properti (`menu.harga`, `menu.fotoUrl`) dan tipe datanya dikunci oleh compiler Dart (*type-safe*).

---

## Slide 11 — Siklus State UI Jaringan & Konfigurasi Target Device
- **Judul Utama:** Menjaga Pengalaman Pengguna (*UX*) Saat Mengakses Jaringan
- **4 Kondisi Tampilan di Flutter (`_buildBody`):**
  1. **Loading State:** `isLoading == true` → `CircularProgressIndicator()` saat menunggu balasan server.
  2. **Error State:** `errorMessage != null` → pesan ramah + tombol **Coba Lagi** (melalui `try-catch`).
  3. **Empty State:** `menus.isEmpty` → informasi ketika server mengembalikan daftar kosong (`[]`).
  4. **Data State:** `ListView.builder` menampilkan `List<MenuFood>` + foto via `Image.network('$baseUrl${menu.fotoUrl}')`.
- **Aturan `baseUrl` & Android Manifest (Tabel Cepat):**
  - Chrome / Windows Desktop: `http://localhost:8080`
  - Android Emulator: `http://10.0.2.2:8080`
  - HP Android Fisik (1 Wi-Fi): `http://<IP-Laptop>:8080`
  - Wajib di `AndroidManifest.xml`: izin `INTERNET` + `android:usesCleartextTraffic="true"` untuk HTTP lokal.

---

## Slide 12 — Peta Alur Demo & Praktikum Hari Ini
- **Judul Utama:** Tahapan Eksekusi Praktikum Terpandu
- **Alur 5 Langkah Berurutan (Stepper Visual):**
  1. **Nyalakan Server & Uji Endpoint:** Jalankan `kantin-kampus-api.exe` (DB SQLite + 6 foto dummy terbuat otomatis) → cek `GET /menus` di Browser & `POST /auth/login` di PowerShell.
  2. **Demo Dart Console:** Jalankan skrip Dart murni untuk melihat `http.get()` + `jsonDecode()` di terminal.
  3. ***Raw Page* Flutter (`sampleMenus`):** Bangun halaman UI utuh dengan data *sample hardcoded* terlebih dahulu.
  4. **Buat Model `MenuFood`:** Siapkan `fromJson` & `toJson` (termasuk `fotoUrl`).
  5. **Hubungkan ke API & Bearer Auth:** Ganti data *hardcoded* dengan `fetchMenus()`, filter kategori, upload foto, serta `POST /menus` / `POST /orders` memakai **Bearer Token**.

---

## Catatan Penyaji untuk Dosen (Speaker Notes Ringkas)
- **Penekanan Utama (Slide 3–9):** Pastikan mahasiswa benar-benar melihat respons JSON asli di browser (`http://localhost:8080/menus`) dan kode status `401` sebelum menulis satu baris pun kode `package:http` di Flutter.
- **Transisi ke Praktikum (Slide 12):** Gunakan **Langkah 4.1 (Dart Console)** sebagai jembatan dari konsep JSON ke Dart, lalu arahkan mahasiswa membuat **Langkah 4.2 (*Raw Page*)** agar tampilan UI selesai dulu sebelum memodifikasinya ke API.
