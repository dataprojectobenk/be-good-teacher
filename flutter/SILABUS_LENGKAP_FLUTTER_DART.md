# Silabus Terpadu Pemrograman Mobile (Flutter & Dart)

**Target Pembaca:** Mahasiswa Teknik Informatika / Rekayasa Perangkat Lunak (pemula pemrograman mobile hingga siap membangun aplikasi *end-to-end*), serta siswa SMK PPLG tingkat lanjut.  
**Jumlah Modul:** **14 Modul Terpadu** *(setara 1 semester akademik / 14 pertemuan @ 170 menit, disusun bertahap dari dasar logika pemrograman hingga aplikasi terintegrasi)*.  
**Alur Pembelajaran:** Variabel & Logika Dart → Function & OOP → Evaluasi 1 → Pengenalan Flutter & Widget → Basic Layout → Complex & Dynamic UI → Evaluasi 2 → Navigation & Routing → Async & State Management (`Provider`) → Form & Validasi → REST API & JSON → Arsitektur Berlapis & Auth → Local Persistence (`SharedPreferences` & SQLite) → Integrasi Aplikasi *End-to-End*.

**Prinsip Desain Kurikulum (*Resource-Aware & Beginner-First*):**
1. **Bertahap dari Nol (*Micro-Step Scaffolding*):** Pertemuan awal dimulai dari konsep paling mendasar (membuat variabel, operasi hitung, perbandingan, percabangan, perulangan) sebelum melangkah ke struktur kompleks.
2. **Satu Kompetensi Inti per Pertemuan:** Materi diprioritaskan dengan urutan **Core** *(wajib dikuasai)* → **Supporting** *(penguatan)* → **Enrichment** *(pengayaan)*, disertai indikator **Minimum Viable Output** agar target tetap tercapai meski waktu praktik terpotong kendala perangkat/emulator.
3. **Continuous Case Study (`KantinKampus`):** Aplikasi **`KantinKampus`** dikembangkan secara bertahap dari skrip CLI Dart di Modul 01 hingga menjadi aplikasi mobile utuh di Modul 14, dilengkapi studi kasus transfer (*Sistem Nilai*, *Perpustakaan*, *Dashboard Akademik*, *To-Do*, *Catatan Pribadi*).

---

## Peta Alur Pembelajaran (5 Fase — 14 Pertemuan)

```text
[Fase 1: Programming Foundation (Dart & OOP)]
  M01: Mengenal Dart, Fundamental Pemrograman (Variabel, Hitung, Cabang, Loop, Collections)
   └──► M02: Function & Object-Oriented Programming (MenuFood & Kalkulator Pesanan)
   ─── (M03: Evaluasi / Quiz 1 — Dart & Logika OOP Mandiri) ───

[Fase 2: UI Development (Flutter & Layouting)]
  M04: Pengenalan Flutter, Struktur Project, & Konsep Widget (Halaman Sambutan)
   └──► M05: Basic Layout Flutter (Container, Padding, Row, Column, Reusable MenuCard)
   └──► M06: Complex & Dynamic UI (Expanded, Flexible, Stack, ListView.builder, GridView)
   ─── (M07: Evaluasi / Quiz 2 — UI Slicing & Dynamic Layout Mandiri) ───

[Fase 3: Application Interaction]
  M08: Navigation & Routing (Navigator push/pop, Passing Data: Home → Catalog → Detail → Cart)
   └──► M09: Asynchronous Programming (Future/async-await) & State Management (Provider)
   └──► M10: Form, Input Handling, & Validasi Multi-Field (Checkout KantinKampus)

[Fase 4: Backend Integration & Software Architecture]
  M11: HTTP Request, JSON Serialization/Deserialization, & RESTful API (GET /menus, POST /orders)
   └──► M12: Layered Architecture (UI → Provider → Repository → Service → API) & Bearer Auth

[Fase 5: Local Persistence & End-to-End Integration]
  M13: Local Persistence — Shared Preferences (Auth State) & SQLite / sqflite (Order History)
   └──► M14: End-to-End Application KantinKampus, Testing, Debugging, & Evaluasi Akhir (Quiz 3)
```

---

## Daftar Modul Terpadu (14 Pertemuan)

| No | Fase | Judul Modul | Topik Inti (*Core*) & Penguatan | *Minimum Viable Output* & Progres `KantinKampus` | Status | Berkas Modul |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **01** | Fase 1 | **Mengenal Dart, Fundamental Pemrograman, & Collections** | `main()`, variabel (`String`, `int`, `double`, `bool`, `var`, `final`, `const`), aritmetika, perbandingan & logika, *Null Safety* (`?`, `??`), `if-else`, `switch`, `for`, `while`, `for-in`, `List`, `Set`, `Map` | Program Dart berjalan dan mengolah data menu `KantinKampus` dari `List<Map<String, dynamic>>` | **Selesai** | [modul-01-dart-fundamental-dan-collections.md](file:///E:/My%20Drive/NITIP/be_good_teacher/flutter/modul-01-dart-fundamental-dan-collections.md) |
| **02** | Fase 1 | **Function & Object-Oriented Programming (OOP) Dart** | Function, parameter & *return value*, *optional/named parameter*, lambda, `Class`, `Object`, *property*, *method*, *constructor*, *encapsulation*, pengenalan *inheritance* | Model `MenuFood` dan kalkulator pesanan berbasis objek berjalan tanpa error | Menunggu Pembuatan | `modul-02-function-dan-oop-dart.md` *(Belum dibuat)* |
| **03** | Fase 1 | **Evaluasi 1: Pemrograman Dart & Logika OOP** | Uji mandiri logika dasar, pengolahan `List`/`Map`, perancangan `Function`, `Class`, *constructor*, *encapsulation*, dan *debugging* sintaks Dart | Solusi program studi kasus Quiz 1 terselesaikan mandiri tanpa bantuan backend/UI | Menunggu Pembuatan | `modul-03-evaluasi-1-dart-dan-oop.md` *(Belum dibuat)* |
| **04** | Fase 2 | **Pengenalan Flutter & Konsep Widget** | Arsitektur Flutter, struktur project (`lib/main.dart`, `pubspec.yaml`), `runApp()`, *Widget Tree*, `BuildContext`, `MaterialApp`, `Scaffold`, `AppBar`, `Text`, `Center`, `Column`, `SizedBox`, `StatelessWidget` | Aplikasi Flutter pertama ter-*render* menampilkan **Halaman Sambutan `KantinKampus`** | Menunggu Pembuatan | `modul-04-pengenalan-flutter-dan-konsep-widget.md` *(Belum dibuat)* |
| **05** | Fase 2 | **Basic Layout Flutter** | Konsep *parent-child* & *constraints* dasar, `Container`, `Padding`, `SizedBox`, `Row`, `Column`, `MainAxisAlignment`, `CrossAxisAlignment`, `MainAxisSize`, `TextStyle`, `BoxDecoration`, `Image.asset` | Komponen *reusable* **`MenuCard`** (Food Card `KantinKampus`) tersusun rapi | Menunggu Pembuatan | `modul-05-basic-layout-flutter.md` *(Belum dibuat)* |
| **06** | Fase 2 | **Complex Layout & Dynamic UI** | `Expanded`, `Flexible`, `Stack` & `Positioned`, `ListView`, `ListView.builder`, `GridView.builder`, pemetaan data *collection* menjadi daftar widget dinamis | **Banner Promo (`Stack`) + Katalog Menu Dinamis** tampil tanpa *overflow* | Menunggu Pembuatan | `modul-06-complex-layout-dan-dynamic-ui.md` *(Belum dibuat)* |
| **07** | Fase 2 | **Evaluasi 2: Desain Antarmuka (UI Slicing) & Layout** | Membaca *requirement* & *mockup*, menyusun *Widget Tree*, implementasi layout statis & `ListView.builder` dari data *dummy* lokal | UI katalog aplikasi hasil *slicing* mandiri sesuai spesifikasi tanpa *overflow* | Menunggu Pembuatan | `modul-07-evaluasi-2-ui-slicing-dan-layout.md` *(Belum dibuat)* |
| **08** | Fase 3 | **Navigation & Routing Multi-Halaman** | Konsep *Navigation Stack*, `Navigator.push()`, `Navigator.pop()`, *passing data* antar-halaman, *returning data*, serta pengenalan *Named Routes* | Alur multi-halaman **`Home → Catalog → Detail → Cart`** terhubung lancar | Menunggu Pembuatan | `modul-08-navigation-dan-routing.md` *(Belum dibuat)* |
| **09** | Fase 3 | **Asynchronous Programming & State Management (`Provider`)** | *Ephemeral state* (`StatefulWidget` & `setState`), `Future`, `async`/`await`, *error handling* `try-catch`, `Stream`, `Provider`, `ChangeNotifier`, `ChangeNotifierProvider`, `Consumer` | **`CartProvider`** mengelola tambah/kurang item dan total keranjang secara reaktif | Menunggu Pembuatan | `modul-09-async-programming-dan-state-management-provider.md` *(Belum dibuat)* |
| **10** | Fase 3 | **Form, Input Handling, & Validasi Multi-Field** | `TextField`, `TextFormField`, `TextEditingController`, `Form` + `GlobalKey<FormState>`, fungsi `validator`, fokus & tipe *keyboard*, *submit* & *reset* form | Halaman **Checkout `KantinKampus`** memvalidasi nama, nomor meja, dan catatan sebelum kirim | Menunggu Pembuatan | `modul-10-form-input-handling-dan-validasi.md` *(Belum dibuat)* |
| **11** | Fase 4 | **HTTP Request, JSON Parsing, & RESTful API** | Konsep *Client-Server*, `GET` & `POST` dengan paket `http`, *HTTP status code*, struktur JSON, *Model Dart* (`fromJson`/`toJson`), *Loading / Error / Empty State*, uji backend lokal `kantin-kampus-api.exe` (Go + SQLite + Bearer Auth) | Katalog menu diambil dari **`GET /menus`**, login mengambil Bearer token, dan kirim **`POST /orders`** / CRUD menu | **Selesai** | [modul-11-http-request-json-dan-restful-api.md](file:///E:/My%20Drive/NITIP/be_good_teacher/flutter/modul-11-http-request-json-dan-restful-api.md) |
| **12** | Fase 4 | **Layered Architecture & Authentication (Bearer Token)** | *Separation of Concerns*, arsitektur berlapis (`UI → Provider → Repository → Service → API`), *login flow*, penyimpanan & pengiriman *Bearer Token*, *protected request*, *logout* | Struktur aplikasi terpisah rapi per *layer* dengan alur **Login & Proteksi Sesi** | Menunggu Pembuatan | `modul-12-layered-architecture-dan-authentication.md` *(Belum dibuat)* |
| **13** | Fase 5 | **Local Persistence: `SharedPreferences` & SQLite (`sqflite`)** | Data sementara vs persisten, `SharedPreferences` untuk preferensi & status token auth, konsep tabel/kolom SQLite, `sqflite`, `DatabaseHelper`, operasi CRUD lokal | Status login tetap tersimpan saat aplikasi ditutup + fitur **Riwayat Pesanan Lokal** | Menunggu Pembuatan | `modul-13-local-persistence-shared-preferences-dan-sqlite.md` *(Belum dibuat)* |
| **14** | Fase 5 | **Integrasi Aplikasi *End-to-End* & Evaluasi Akhir (Quiz 3)** | Integrasi alur penuh (`Login → Home → Catalog → Detail → Cart → Checkout → Order → History`), *functional testing*, *debugging*, *refactoring*, persiapan *build/release* | Aplikasi **`KantinKampus` End-to-End** utuh, teruji, dan siap dipresentasikan | Menunggu Pembuatan | `modul-14-end-to-end-application-kantinkampus.md` *(Belum dibuat)* |

---

## Matriks Perkembangan Kompetensi Lintas Pertemuan (*Cross-Cutting*)

| Kompetensi | Fase 1 (M01–M03) | Fase 2 (M04–M07) | Fase 3 (M08–M10) | Fase 4 (M11–M12) | Fase 5 (M13–M14) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Debugging & Error Handling** | *Syntax error*, tipe data, *Null Safety*, indeks `List` | *Widget error*, *RenderFlex overflow*, *missing asset* | *Route error*, `setState` saat *disposed*, *async try-catch*, *validation error* | *HTTP status error*, *JSON key mismatch*, *dependency coupling* | *SQLite schema/query error*, *end-to-end integration debugging* |
| **Code Quality & Struktur** | Penamaan `camelCase`, komentar kontekstual, fungsi modular | Dekomposisi widget, *reusable component* (`MenuCard`) | Pemisahan file halaman (`screens/`) & state (`providers/`) | Pemisahan *Model*, *Service*, *Repository*, dan *Provider* | *Refactoring* terstruktur & kebersihan dependensi |
| **UI Quality & Responsiveness** | Fokus keterbacaan output konsol | *Spacing*, *alignment*, `Expanded`/`Flexible`, *scrolling* | *Feedback* visual (*loading indicator*, pesan validasi jelas) | *Loading / Error / Empty state* dari jaringan | Konsistensi alur UX *Login* hingga *Order History* |

### Kebijakan Evaluasi (*Taught Curriculum Alignment*)
1. Materi pada suatu pertemuan **tidak boleh melompat** mengandalkan fitur pertemuan berikutnya (misal: Modul 04–07 belum menggunakan `Provider`, API, atau SQLite).
2. Soal Quiz 1 (Modul 03), Quiz 2 (Modul 07), dan Quiz 3 / Tugas Akhir (Modul 14) hanya menguji kompetensi **Core** yang sudah dipelajari hingga titik evaluasi tersebut.
3. Slot **Quiz Cadangan / Remedial** disiapkan apabila kalender akademik terpotong hari libur atau diperlukan evaluasi ulang (*resource-aware buffer*).

---

## Dokumen Pendukung & Pegangan Pengajar

- **Aplikasi Backend Latihan (Go + SQLite — Folder Terpisah):** [kantin-kampus-api/README.md](file:///E:/My%20Drive/NITIP/be_good_teacher/kantin-kampus-api/README.md) | [API_DOCUMENTATION.md](file:///E:/My%20Drive/NITIP/be_good_teacher/kantin-kampus-api/API_DOCUMENTATION.md)  
  *Berisi source code Go + SQLite (`modernc.org/sqlite`), mekanisme Register/Login + Bearer Token, CRUD `/menus` dan `/orders`, unggah & penyajian foto (`/upload`, `/uploads/*`), serta binary standalone Windows siap bagikan.*
- **Lampiran Referensi Cepat:** `LAMPIRAN_REFERENSI_CEPAT_FLUTTER.md` *(Menunggu Pembuatan)*  
  *Berisi ringkasan sintaks Dart, daftar Widget Flutter, referensi HTTP/REST API, standar struktur folder proyek, alur dasar Git, dan panduan cepat debugging Flutter.*
- **Buku Kunci Jawaban & Rubrik Penilaian Pengajar:** `KUNCI_JAWABAN_DAN_RUBRIK_FLUTTER.md` *(Menunggu Pembuatan)*  
  *Menghimpun seluruh solusi latihan bertingkat, kode referensi tiap tahap `KantinKampus`, pembahasan soal evaluasi, serta rubrik penilaian Quiz 1–3 secara terpisah dari modul belajar siswa.*
