# KantinKampus Practice API (Go + SQLite)

Aplikasi backend ringan berbasis **Go (`net/http`)** dan **SQLite (`modernc.org/sqlite` Pure Go)** untuk bahan latihan mahasiswa/siswa pada mata kuliah Pemrograman Mobile (Flutter & Dart), khususnya **Modul 11 (REST API & JSON)** dan **Modul 12 (Layered Architecture & Bearer Authentication)**.

> **Dokumentasi API Lengkap (Payload, Response Contoh, Query Params, cURL/PowerShell/Flutter):**  
> Baca [API_DOCUMENTATION.md](file:///E:/My%20Drive/NITIP/be_good_teacher/kantin-kampus-api/API_DOCUMENTATION.md)

---

## 1. Menjalankan File `.exe` Langsung (Untuk Siswa)

Siswa **tidak perlu menginstal Go maupun database server** (MySQL/XAMPP/PostgreSQL). Cukup salin berkas `dist/kantin-kampus-api.exe` ke komputer masing-masing:

1. Klik dua kali `kantin-kampus-api.exe` (atau jalankan melalui terminal/PowerShell):
   ```powershell
   .\kantin-kampus-api.exe
   ```
2. **Inisialisasi Otomatis:** Server memeriksa terlebih dahulu keberadaan database `kantin_kampus.db` dan folder `uploads/`. Jika belum ada, sistem **otomatis membuat database SQLite**, tabel, **6 data menu dummy**, **6 foto menu dummy PNG** (tertanam di dalam `.exe`), dan **1 akun demo** (`mahasiswa@kantinkampus.test` / password `rahasia123`).
3. Gunakan alamat berikut di kode Flutter Anda sesuai perangkat pengujian:
   - **Flutter Web (Chrome) / Windows Desktop:** `http://localhost:8080`
   - **Android Emulator:** `http://10.0.2.2:8080`
   - **HP Android Fisik (satu jaringan Wi-Fi):** lihat alamat `HP Fisik (1 WiFi)` yang tercetak di layar konsol server.

### Opsi Flag Tambahan
```powershell
.\kantin-kampus-api.exe -port 9000 -db data_latihan.db -uploads foto_menu
```

---

## 2. Daftar Endpoint API, Foto Menu, & Mekanisme Bearer Token

| Method & Path | Autentikasi | Fungsi |
| :--- | :--- | :--- |
| `GET /` atau `GET /health` | Publik | Cek status server & daftar endpoint |
| `POST /auth/register` | Publik | Daftar akun baru → mengembalikan `token` Bearer |
| `POST /auth/login` | Publik | Login email & password → mengembalikan `token` Bearer |
| `GET /auth/me` | **Wajib Bearer** | Mengambil profil pengguna dari token aktif |
| `POST /auth/logout` | **Wajib Bearer** | Menghapus/mencabut token aktif dari SQLite |
| `GET /menus` | Publik | Daftar menu lengkap dengan `foto_url` *(opsional: `?kategori=Makanan`, `?search=nasi`, `?tersedia=true`)* |
| `GET /menus/{id}` | Publik | Detail 1 menu berdasarkan ID |
| `POST /menus` | **Wajib Bearer** | Tambah menu baru (`application/json` atau `multipart/form-data` + file `foto`) |
| `PUT /menus/{id}` | **Wajib Bearer** | Ubah data menu (`application/json` atau `multipart/form-data` + file `foto`) |
| `DELETE /menus/{id}` | **Wajib Bearer** | Menghapus menu berdasarkan ID |
| `POST /upload` | **Wajib Bearer** | Unggah foto terpisah (`multipart/form-data` field `foto`, maks 5 MB, JPG/PNG/WEBP) → mengembalikan `foto_url` |
| `GET /uploads/{file}` | Publik | Mengakses file foto statis (dummy maupun hasil upload) untuk `Image.network()` |
| `GET /orders` | **Wajib Bearer** | Melihat riwayat pesanan milik user yang login |
| `POST /orders` | **Wajib Bearer** | Membuat pesanan baru (`menu_id` divalidasi ke SQLite) |

### Akun Demo Bawaan
- **Email:** `mahasiswa@kantinkampus.test`
- **Password:** `rahasia123`

### Contoh Uji Cepat (PowerShell)
```powershell
# 1. Login untuk mendapatkan Bearer Token
$login = Invoke-RestMethod -Uri "http://localhost:8080/auth/login" -Method POST -ContentType "application/json" -Body '{"email":"mahasiswa@kantinkampus.test","password":"rahasia123"}'
$token = $login.data.token

# 2. Tambah menu baru via JSON
Invoke-RestMethod -Uri "http://localhost:8080/menus" -Method POST -Headers @{ Authorization = "Bearer $token" } -ContentType "application/json" -Body '{"nama":"Bakso Urat","harga":16000,"kategori":"Makanan","deskripsi":"Bakso daging sapi","foto_url":"/uploads/soto-ayam.png","tersedia":true}'

# 3. Lihat daftar menu (termasuk foto_url)
Invoke-RestMethod -Uri "http://localhost:8080/menus" -Method GET
```

---

## 3. Cara Kompilasi Ulang `.exe` (Untuk Pengajar)

Karena menggunakan driver SQLite Pure Go (`modernc.org/sqlite`) dan `//go:embed` untuk foto dummy, proses kompilasi tidak memerlukan `gcc` atau CGO:

```powershell
cd kantin-kampus-api
go mod tidy
$env:CGO_ENABLED="0"
go build -ldflags="-s -w" -o dist\kantin-kampus-api.exe .
```
