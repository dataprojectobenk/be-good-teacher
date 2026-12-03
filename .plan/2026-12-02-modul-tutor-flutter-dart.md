# Rencana Penyusunan Modul Tutor Pemrograman Mobile (Flutter & Dart)

**Status:** Menunggu Persetujuan Pengguna (Fase 1 — Pre-Execution Plan)
**Tanggal:** 2026-12-02
**Target Direktori Output:** `E:\My Drive\NITIP\be_good_teacher\flutter\`

---

## 1. Tujuan & Ruang Lingkup

Menyusun paket **Modul Tutor Pemrograman Mobile (Flutter & Dart)** yang terstruktur, siap pakai untuk pembelajaran mandiri maupun perkuliahan/praktikum tatap muka (14 pertemuan @ 170 menit), dengan menggabungkan:
1. **Substansi Kurikulum & Continuous Case Study** dari repositori referensi Google Drive (`Mobile Programming` — `MASTER MAPPING SEMESTER`, `Mapping Kurikulum Pemrograman Mobile.md`, `Modul Materi Pemrograman Mobile`, serta dokumen `jobsheet/` dan `tester/`).
2. **Standar Kualitas & Format 8 Bagian** yang telah diterapkan pada repositori `be_good_teacher` ([mysql/](file:///E:/My%20Drive/NITIP/be_good_teacher/mysql) dan [supabase/](file:///E:/My%20Drive/NITIP/be_good_teacher/supabase)).

### Audit Referensi Awal (Google Drive `Mobile Programming`)
Hasil inspeksi berkas pada folder referensi:
- **Sudah tersedia (sebagai bahan dasar):**
  - Peta kurikulum 14 pertemuan lengkap (`MASTER MAPPING SEMESTER` & `Mapping Kurikulum Pemrograman Mobile.md`) dengan prinsip *One Meeting One Core Competency*, *Resource-Aware Learning* (`Core` → `Supporting` → `Enrichment` + *Minimum Viable Output*), serta *Continuous Case Study* aplikasi **`KantinKampus`**.
  - Draft materi narasi gabungan (`Modul Materi Pemrograman Mobile`) untuk Bab 1, 2, 4, 5, 6, 8, 9, 10, 11, 12, 13, 14.
  - Draft jobsheet & evaluasi parsial (`JOBSHEET PERTEMUAN 2`, `JOBSHEET PERTEMUAN 4`, `QUIZ 1`, `QUIZ 2`) dan 4 dek slide presentasi.
- **Celah yang akan diselesaikan pada penyusunan modul tutor baru:**
  1. Memecah draft gabungan (14.575 baris) menjadi **14 berkas modul Markdown modular** yang konsisten, rapi, dan memiliki *syntax highlighting* Dart/YAML/bash yang valid.
  2. Menyeragamkan setiap modul ke dalam **pola 8 bagian terpadu** (Prasyarat & Jembatan Konsep, Kamus Teknis, Persiapan Lingkungan, Contoh Praktik Bertingkat dengan *State/Widget Tree Tracing*, Verifikasi Output & Troubleshooting, Latihan/Praktikum Bertingkat, Panduan Evaluasi & Checklist Mandiri, Ringkasan & Refleksi).
  3. Melengkapi modul evaluasi yang sebelumnya kosong di dokumen materi utama (**Modul 03: Evaluasi 1 — Dart & OOP** dan **Modul 07: Evaluasi 2 — UI Slicing & Layout**) serta melengkapi jobsheet praktikum bertingkat untuk seluruh pertemuan (**P1–P14**).
  4. Menyediakan dokumen terpisah **Kunci Jawaban & Rubrik Penilaian Pengajar** dan **Lampiran Referensi Cepat** (Dart, Widget, REST API, Struktur Project, Git, Debugging).

---

## 2. Kebutuhan Sistem & Dependensi

- **Lingkungan Praktik yang Didukung:**
  - Fase 1 (Modul 01–03): DartPad (`dartpad.dev`) atau Dart SDK + VS Code (ringan untuk seluruh spesifikasi perangkat).
  - Fase 2–5 (Modul 04–14): Flutter SDK (Channel Stable), Dart SDK (Null Safety), VS Code / Android Studio, Emulator Android / Perangkat Fisik / Chrome (`flutter run`), serta `json-server` / Mock REST API untuk Modul 11–12.
- **Paket Eksternal (sesuai cakupan kurikulum):**
  - `provider` (Modul 09, 12, 14)
  - `http` (Modul 11, 12, 14)
  - `shared_preferences` & `sqflite` / `path` (Modul 13, 14)
- **Prinsip Pedagogis:**
  - *Resource-Aware*: Prioritas `Core → Supporting → Enrichment` dengan indikator *Minimum Viable Output* pada setiap pertemuan.
  - *Continuous Case Study*: Aplikasi **`KantinKampus`** berkembang bertahap dari CLI Dart hingga aplikasi mobile *end-to-end*, didampingi mini-case transfer (`Sistem Nilai`, `Perpustakaan`, `Dashboard Akademik`, `To-Do`, `Catatan Pribadi`).
  - *Anti-Leakage Kunci Jawaban*: Soal evaluasi/praktikum pada modul siswa hanya menyertakan *Target Output Visual* dan *Checklist*, sedangkan kode solusi utuh disimpan terpisah di dokumen instruktur.

---

## 3. Rancangan Arsitektur & Struktur Berkas (`flutter/`)

```text
flutter/
├── SILABUS_LENGKAP_FLUTTER_DART.md                 # Peta semester, dependency materi, matriks Core/Supporting/Enrichment
├── KUNCI_JAWABAN_DAN_RUBRIK_FLUTTER.md             # Pegangan instruktur: solusi latihan, pembahasan kode, & rubrik Quiz 1–3
├── LAMPIRAN_REFERENSI_CEPAT_FLUTTER.md             # Quick Reference Dart, Widget, REST API, Struktur Folder, Git, & Debugging
│
├── [Fase 1: Programming Foundation — Dart & OOP]
├── modul-01-dart-fundamental-dan-collections.md
├── modul-02-function-dan-oop-dart.md
├── modul-03-evaluasi-1-dart-dan-oop.md
│
├── [Fase 2: UI Development — Flutter & Layouting]
├── modul-04-pengenalan-flutter-dan-konsep-widget.md
├── modul-05-basic-layout-flutter.md
├── modul-06-complex-layout-dan-dynamic-ui.md
├── modul-07-evaluasi-2-ui-slicing-dan-layout.md
│
├── [Fase 3: Application Interaction]
├── modul-08-navigation-dan-routing.md
├── modul-09-async-programming-dan-state-management-provider.md
├── modul-10-form-input-handling-dan-validasi.md
│
├── [Fase 4: Backend & Software Architecture]
├── modul-11-http-request-json-dan-restful-api.md
├── modul-12-layered-architecture-dan-authentication.md
│
└── [Fase 5: Persistence & End-to-End Integration]
    ├── modul-13-local-persistence-shared-preferences-dan-sqlite.md
    └── modul-14-end-to-end-application-kantinkampus.md
```

### Standar Struktur Internal Tiap Modul Tutor (8 Bagian)
1. **Prasyarat, Jembatan Konsep (*Why Before How*), & Peta Alur** (memuat matriks *Core / Supporting / Enrichment* dan *Minimum Viable Output*).
2. **Kamus Sintaks, Widget, & Argumen Dasar** (tabel referensi cepat fungsi/widget/properti).
3. **Persiapan Lingkungan & Tooling** (langkah verifikasi DartPad / SDK / `pubspec.yaml` / emulator sesuai fase).
4. **Contoh Praktik Bertingkat — Studi Kasus `KantinKampus`** (Dasar → Menengah → Lanjut → Pendalaman, dengan diagram ASCII *Widget Tree* / alur data dan *State Tracing*).
5. **Verifikasi Output & Panduan Troubleshooting** (ekspektasi output normal dan daftar error umum + perbaikannya).
6. **Praktikum & Latihan Bertingkat** (menggabungkan pola *Follow → Complete → Modify → Build* serta soal transfer kasus non-kantin).
7. **Panduan Evaluasi, Target Output Visual, & Checklist Mandiri** (tautan silang ke dokumen kunci jawaban instruktur).
8. **Ringkasan Cepat & Refleksi Pemahaman**.

---

## 4. Tahapan Eksekusi Bertahap

- [x] **Fase 1 — Audit Referensi & Perencanaan (`.plan/`)**: Menginspeksi seluruh dokumen di folder Drive `Mobile Programming`, memetakan celah dengan standar `be_good_teacher`, menyusun dokumen rencana ini, dan membuka di VS Code untuk persetujuan pengguna.
- [x] **Fase 1.5 — Pilot Contoh 1 Modul (Selesai & Direvisi untuk Pemula)**: Menyusun dan merevisi 1 modul contoh (`flutter/modul-01-dart-fundamental-dan-collections.md`) dari level paling dasar hingga pengolahan `List<Map<String, dynamic>>`.
- [x] **Fase 2A — Dokumen Indeks Silabus**: Menyusun `flutter/SILABUS_LENGKAP_FLUTTER_DART.md` (14 pertemuan, 5 fase, matriks Core/Supporting/Enrichment, Minimum Viable Output).
- [ ] **Fase 2B — Fondasi Dart & Lampiran (Modul 02–03 + Lampiran)**: Menyusun `LAMPIRAN_REFERENSI_CEPAT_FLUTTER.md`, `modul-02-function-dan-oop-dart.md`, `modul-03-evaluasi-1-dart-dan-oop.md`, serta bagian awal `KUNCI_JAWABAN_DAN_RUBRIK_FLUTTER.md`.
- [ ] **Fase 3 — UI Development & Interaksi Dasar (Modul 04–10)**: Menyusun modul Flutter Widget, Layout I & II, Evaluasi 2 (UI Slicing), Navigation, Async & Provider State Management, serta Form & Validasi beserta kunci jawabannya.
- [ ] **Fase 4 — Backend, Arsitektur, Persistence, & Integrasi Akhir (Modul 11–14) + Finalisasi**:
  - [x] **Backend Latihan Go + SQLite (Terpisah di `kantin-kampus-api/`)**: Menyusun API Register/Login (bcrypt), proteksi Bearer Token, CRUD `/menus` & `/orders`, upload & serving foto (`/upload`, `/uploads/*`) dengan 6 foto dummy embedded + auto-generate DB SQLite, unit/integration test, & compile standalone `dist/kantin-kampus-api.exe`.
  - [x] **Modul 11 (`modul-11-http-request-json-dan-restful-api.md`)**: Selesai disusun dan direvisi (definisi REST API, endpoint, payload, JSON, response code, dukungan foto, & integrasi `kantin-kampus-api.exe`).
  - [ ] **Modul 12–14, Kunci Jawaban, & Verifikasi Akhir**.

---

## 5. Analisis Risiko & Mitigasi

| Risiko | Dampak | Mitigasi |
| :--- | :--- | :--- |
| **Perubahan API/Versi Flutter & Paket** (mis. `Material 3`, `ColorScheme`, versi `provider`/`http`/`sqflite`, `WillPopScope` → `PopScope`) | Contoh kode di draft lama berpotensi memicu warning *deprecated* atau error pada Flutter terbaru | Memverifikasi dan memodernisasi seluruh cuplikan kode Dart 3.x / Flutter 3.x yang *null-safe* dan bebas API usang |
| **Ketidaksinkronan Materi Antar-Pertemuan** (mis. memakai `Provider` sebelum Modul 09 atau API sebelum Modul 11) | Peserta didik kebingungan karena lompatan prasyarat | Menjaga ketat aturan *Master Mapping*: P4–P7 murni UI/Stateless/Collection, P8 navigasi dasar, P9 state/async, dst. |
| **Dokumen Terlalu Panjang / Sulit Dipelajari Mandiri** | Materi terasa seperti diktat kering tanpa alur praktik | Memecah menjadi 14 berkas modul terpisah dengan batas jelas antara *Core* (wajib) dan *Enrichment* (opsional) serta *Minimum Viable Output* |
| **Beban Perangkat Spesifikasi Rendah** | Emulator lambat memotong waktu praktikum | Menyediakan opsi ringan di bagian Persiapan Lingkungan (DartPad untuk P1–P3, target Chrome/Linux/Windows desktop atau perangkat fisik USB debugging untuk P4–P14) |
