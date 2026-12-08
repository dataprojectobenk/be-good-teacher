# DRAFT NILAI SEMUA PRAKTIKUM — KELAS XII-PPLG
**Mata Pelajaran:** Rekayasa Perangkat Lunak (Basis Data, Pemrograman Web Laravel, & Desktop C# WinForms)  
**Kelas / Tingkat:** XII-PPLG (17 Siswa Terdaftar)  
**Sumber Data:** Basis Data `db_lab_praktikum` (Portal Lab Praktikum RPL)  
**Tanggal Rekap:** 2026-12-08  
**Standar KKM:** 75  

---

## 1. KEBIJAKAN STRUKTUR PENILAIAN KELAS XII-PPLG
1. **Basis Data (SQL):** Memiliki **Praktikum 1 (`#9`)**, **Praktikum 2 (`#12`)**, **Rata-rata P1 & P2**, **Remedial 1 (`#14`)**, dan **Remedial 2 (`#19`)** bagi siswa yang belum tuntas pada perhitungan Remedial 1.
2. **Pemrograman Web (Laravel):** **Tidak ada Praktikum 2** (katalog `#10` tidak dilaksanakan). Hanya terdapat **Praktikum 1 (`#7`)**, **Rata-rata** (sama dengan nilai P1), dan **Remedial (`#13`)**.
3. **Pemrograman Desktop (C# WinForms):** **Tidak ada Praktikum 2**. Sesi `soal_id = 11` (yang sebelumnya berlabel Praktikum 2 di katalog) ditetapkan sebagai **Remedial 1**, sehingga susunan nilai menjadi **Praktikum 1 (`#8`)**, **Rata-rata** (sama dengan nilai P1), **Remedial 1 (`#11`)**, dan **Remedial 2 (`#16`)** bagi siswa yang belum lulus KKM (&lt; 75) pada Remedial 1.

---

## 2. HASIL PEMERIKSAAN JAWABAN YANG BELUM DINILAI
Sebelum menyusun rekapitulasi, ditemukan **1 pengumpulan** di tabel `pengumpulan` dengan status `nilai IS NULL`, yang telah diperiksa dan dinilai langsung terhadap basis data uji:
- **Siswa:** `M. Arfal Kautsar` (`NIS: 0094448607`, `user_id = 8`)
- **Sesi Soal:** Praktikum 2 — Basis Data SQL (`soal_id = 12`, `pengumpulan.id = 120`)
- **Berkas Jawaban:** [JWB_12_0094448607_1795588229.sql](file:///C:/xampp/htdocs/src/uploads/JWB_12_0094448607_1795588229.sql)
- **Nilai & Feedback:** **20 / 100** (telah disimpan ke `db_lab_praktikum.pengumpulan`). Soal 2 (`UPDATE ARM-02`) tepat; Soal 1 *hardcoded* 3 `UPDATE` per `id_armada` (tanpa formula `tarif_per_kg * 1.10`); Soal 3 salah kolom `WHERE` (`id_armada = "batal"`, seharusnya `status_kirim = 'Batal'`); Soal 4 syntax error (`SELECT FROM`); Soal 5–10 belum dikerjakan.

> **Catatan Berkas Tambahan:** Ditemukan berkas *orphan* [JWB_9_0096854597_1794795392.sql](file:///C:/xampp/htdocs/src/uploads/JWB_9_0096854597_1794795392.sql) (NIS `0096854597` / Muhamad Ilham Aziz Maulana, timestamp `2026-11-16 09:16:32`) di folder `src/uploads`, tetapi tidak tercatat di tabel `pengumpulan` karena akun aktif `user_id = 53` dibuat pada `2026-11-17 07:30:47`.

---

## 3. REKAPITULASI NILAI GABUNGAN (PRAKTIKUM, RATA-RATA PER MAPEL, & REMEDIAL)

> **Catatan:** Pada Basis Data, `BD Rata²` = `(P1 + P2) / 2` (belum kumpul `-` dihitung `0`). Pada Web Laravel & Desktop C# (tanpa Praktikum 2), `Rata²` = nilai `P1` (`0` jika belum kumpul).

| No | NIS | Nama Siswa | BD P1 (`#9`) | BD P2 (`#12`) | **BD Rata²** | BD Rem 1 (`#14`) | BD Rem 2 (`#19`) | Web P1 (`#7`) | **Web Rata²** | Web Rem (`#13`) | Desk P1 (`#8`) | **Desk Rata²** | Desk Rem 1 (`#11`) | Desk Rem 2 (`#16`) |
| :-: | :---: | :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | `0096879959` | **aldiansyah** | 10 | 40 | **25.0** | 0 | 54 | 68 | **68.0** | 27 | 45 | **45.0** | 64 | - |
| 2 | `3093595948` | **ARYA PANCA NAGARA** | 71 | 39 | **55.0** | **78** | **99** | 72 | **72.0** | 45 | 48 | **48.0** | 60 | - |
| 3 | `242507005` | **Azril Rizkiansyah** | 71 | 37 | **54.0** | 61 | 72 | **84** | **84.0** | - | 65 | **65.0** | 70 | - |
| 4 | `242507007` | **Dimas Ghifari Azhar Maulana** | **82** | 20 | **51.0** | 37 | **82** | **84** | **84.0** | - | **76** | **76.0** | - | - |
| 5 | `242507008` | **Fahrizal Rakha Gunawan** | **87** | 54 | **70.5** | **94** | - | **77** | **77.0** | - | **92** | **92.0** | - | - |
| 6 | `242507009` | **Fida Fatah kabalhu** | 55 | 41 | **48.0** | **100** | **90** | 66 | **66.0** | 58 | 48 | **48.0** | 50 | - |
| 7 | `0094448607` | **M. Arfal Kautsar** | 48 | **20** *(baru dinilai)* | **34.0** | 50 | 60 | **78** | **78.0** | - | 30 | **30.0** | - | - |
| 8 | `0096854597` | **Muhamad Ilham Aziz Maulana** | - | - | **0.0** | 44 | 51 | **77** | **77.0** | - | 40 | **40.0** | 10 | - |
| 9 | `0081980338` | **Muhamad Rafael** | 49 | 18 | **33.5** | 46 | 42 | - | **0.0** | 40 | 40 | **40.0** | 40 | - |
| 10 | `0092726620` | **Muhamad Rifqi s** | **84** | 35 | **59.5** | **80** | **82** | **80** | **80.0** | - | 50 | **50.0** | 43 | - |
| 11 | `252607003` | **rafif muhammad fairuzizuan** | - | 31 | **15.5** | 67 | 4 | **79** | **79.0** | - | 45 | **45.0** | 39 | - |
| 12 | `242507012` | **Rahmadika zikri** | 52 | 31 | **41.5** | **96** | **99** | **85** | **85.0** | - | 55 | **55.0** | 56 | - |
| 13 | `2425070123` | **Rais Prayata Wgn** | 44 | 43 | **43.5** | **97** | **94** | **80** | **80.0** | - | 65 | **65.0** | 65 | - |
| 14 | `3080277728` | **Ryanza Aulia Pratama** | 50 | - | **25.0** | - | 28 | - | **0.0** | 55 | 25 | **25.0** | 51 | - |
| 15 | `0085361615` | **Siti Aminah** | 10 | 38 | **24.0** | 33 | 57 | 66 | **66.0** | 27 | 40 | **40.0** | 52 | - |
| 16 | `00094478877` | **Tita** | 25 | 28 | **26.5** | - | 60 | 67 | **67.0** | - | 30 | **30.0** | - | - |
| 17 | `242507105` | **Wika Bima Santoso** | **83** | 43 | **63.0** | 51 | 56 | **77** | **77.0** | - | 45 | **45.0** | 62 | - |

---

## 4. RINCIAN PER MATA PELAJARAN (KELAS XII-PPLG)

### A. Basis Data (SQL) — P1 (`#9`), P2 (`#12`), Rata-rata, Remedial 1 (`#14`), & Remedial 2 (`#19`)
| No | NIS | Nama Siswa | P1 | P2 | Rata-rata (P1 & P2) | Rem 1 | Rem 2 | Status KKM (75) |
| :-: | :---: | :--- | :-: | :-: | :-: | :-: | :-: | :--- |
| 1 | `242507008` | Fahrizal Rakha Gunawan | 87 | 54 | **70.5** | 94 | - | Tuntas (Non-Remedial 2) |
| 2 | `0092726620` | Muhamad Rifqi s | 84 | 35 | **59.5** | 80 | 82 | Tuntas Remedial 2 (P1 Tuntas) |
| 3 | `3093595948` | ARYA PANCA NAGARA | 71 | 39 | **55.0** | 78 | 99 | Tuntas Remedial 2 |
| 4 | `242507007` | Dimas Ghifari Azhar Maulana | 82 | 20 | **51.0** | 37 | 82 | Tuntas Remedial 2 (P1 Tuntas) |
| 5 | `242507009` | Fida Fatah kabalhu | 55 | 41 | **48.0** | 100 | 90 | Tuntas Remedial 2 |
| 6 | `2425070123` | Rais Prayata Wgn | 44 | 43 | **43.5** | 97 | 94 | Tuntas Remedial 2 |
| 7 | `242507012` | Rahmadika zikri | 52 | 31 | **41.5** | 96 | 99 | Tuntas Remedial 2 |
| 8 | `242507105` | Wika Bima Santoso | 83 | 43 | **63.0** | 51 | 56 | Tuntas P1 (Rem 1 & Rem 2 &lt; 75) |
| 9 | `242507005` | Azril Rizkiansyah | 71 | 37 | **54.0** | 61 | 72 | Belum Tuntas Remedial 2 |
| 10 | `0094448607` | M. Arfal Kautsar | 48 | 20 | **34.0** | 50 | 60 | Belum Tuntas Remedial 2 |
| 11 | `0081980338` | Muhamad Rafael | 49 | 18 | **33.5** | 46 | 42 | Belum Tuntas Remedial 2 |
| 12 | `00094478877` | Tita | 25 | 28 | **26.5** | - | 60 | Belum Tuntas Remedial 2 |
| 13 | `0096879959` | aldiansyah | 10 | 40 | **25.0** | 0 | 54 | Belum Tuntas Remedial 2 |
| 14 | `3080277728` | Ryanza Aulia Pratama | 50 | - | **25.0** | - | 28 | Belum Tuntas Remedial 2 |
| 15 | `0085361615` | Siti Aminah | 10 | 38 | **24.0** | 33 | 57 | Belum Tuntas Remedial 2 |
| 16 | `252607003` | rafif muhammad fairuzizuan | - | 31 | **15.5** | 67 | 4 | Belum Tuntas Remedial 2 |
| 17 | `0096854597` | Muhamad Ilham Aziz Maulana | - | - | **0.0** | 44 | 51 | Belum Tuntas Remedial 2 |

### B. Pemrograman Web (Laravel) — Tidak Ada Praktikum 2 (`P1 #7`, Rata-rata, & Remedial `#13`)
| No | NIS | Nama Siswa | P1 (`#7`) | Rata-rata | Remedial (`#13`) | Status KKM (75) |
| :-: | :---: | :--- | :-: | :-: | :-: | :--- |
| 1 | `242507012` | Rahmadika zikri | 85 | **85.0** | - | Tuntas P1 |
| 2 | `242507005` | Azril Rizkiansyah | 84 | **84.0** | - | Tuntas P1 |
| 3 | `242507007` | Dimas Ghifari Azhar Maulana | 84 | **84.0** | - | Tuntas P1 |
| 4 | `0092726620` | Muhamad Rifqi s | 80 | **80.0** | - | Tuntas P1 |
| 5 | `2425070123` | Rais Prayata Wgn | 80 | **80.0** | - | Tuntas P1 |
| 6 | `252607003` | rafif muhammad fairuzizuan | 79 | **79.0** | - | Tuntas P1 |
| 7 | `0094448607` | M. Arfal Kautsar | 78 | **78.0** | - | Tuntas P1 |
| 8 | `242507008` | Fahrizal Rakha Gunawan | 77 | **77.0** | - | Tuntas P1 |
| 9 | `0096854597` | Muhamad Ilham Aziz Maulana | 77 | **77.0** | - | Tuntas P1 |
| 10 | `242507105` | Wika Bima Santoso | 77 | **77.0** | - | Tuntas P1 |
| 11 | `3093595948` | ARYA PANCA NAGARA | 72 | **72.0** | 45 | Belum Tuntas (Remedial Susulan) |
| 12 | `0096879959` | aldiansyah | 68 | **68.0** | 27 | Belum Tuntas (Remedial Susulan) |
| 13 | `00094478877` | Tita | 67 | **67.0** | - | Belum Tuntas (Rem Belum Kumpul) |
| 14 | `242507009` | Fida Fatah kabalhu | 66 | **66.0** | 58 | Belum Tuntas (Remedial Susulan) |
| 15 | `0085361615` | Siti Aminah | 66 | **66.0** | 27 | Belum Tuntas (Remedial Susulan) |
| 16 | `3080277728` | Ryanza Aulia Pratama | - | **0.0** | 55 | Belum Tuntas (P1 Belum Kumpul, Rem Susulan) |
| 17 | `0081980338` | Muhamad Rafael | - | **0.0** | 40 | Belum Tuntas (P1 Belum Kumpul, Rem Susulan) |

### C. Pemrograman Desktop (C# WinForms) — Tidak Ada Praktikum 2 (`P1 #8`, Rata-rata, Remedial 1 `#11`, & Remedial 2 `#16`)
| No | NIS | Nama Siswa | P1 (`#8`) | Rata-rata | Remedial 1 (`#11`) | Remedial 2 (`#16`) | Status Kelulusan Desktop |
| :-: | :---: | :--- | :-: | :-: | :-: | :-: | :--- |
| 1 | `242507008` | Fahrizal Rakha Gunawan | 92 | **92.0** | - | - | **Lulus P1** |
| 2 | `242507007` | Dimas Ghifari Azhar Maulana | 76 | **76.0** | - | - | **Lulus P1** |
| 3 | `242507005` | Azril Rizkiansyah | 65 | **65.0** | 70 | - | Belum Lulus Rem 1 &rarr; **Lanjut Remedial 2** |
| 4 | `2425070123` | Rais Prayata Wgn | 65 | **65.0** | 65 | - | Belum Lulus Rem 1 &rarr; **Lanjut Remedial 2** |
| 5 | `242507012` | Rahmadika zikri | 55 | **55.0** | 56 | - | Belum Lulus Rem 1 &rarr; **Lanjut Remedial 2** |
| 6 | `0092726620` | Muhamad Rifqi s | 50 | **50.0** | 43 | - | Belum Lulus Rem 1 &rarr; **Lanjut Remedial 2** |
| 7 | `3093595948` | ARYA PANCA NAGARA | 48 | **48.0** | 60 | - | Belum Lulus Rem 1 &rarr; **Lanjut Remedial 2** |
| 8 | `242507009` | Fida Fatah kabalhu | 48 | **48.0** | 50 | - | Belum Lulus Rem 1 &rarr; **Lanjut Remedial 2** |
| 9 | `0096879959` | aldiansyah | 45 | **45.0** | 64 | - | Belum Lulus Rem 1 &rarr; **Lanjut Remedial 2** |
| 10 | `242507105` | Wika Bima Santoso | 45 | **45.0** | 62 | - | Belum Lulus Rem 1 &rarr; **Lanjut Remedial 2** |
| 11 | `252607003` | rafif muhammad fairuzizuan | 45 | **45.0** | 39 | - | Belum Lulus Rem 1 &rarr; **Lanjut Remedial 2** |
| 12 | `0085361615` | Siti Aminah | 40 | **40.0** | 52 | - | Belum Lulus Rem 1 &rarr; **Lanjut Remedial 2** |
| 13 | `0081980338` | Muhamad Rafael | 40 | **40.0** | 40 | - | Belum Lulus Rem 1 &rarr; **Lanjut Remedial 2** |
| 14 | `0096854597` | Muhamad Ilham Aziz Maulana | 40 | **40.0** | 10 | - | Belum Lulus Rem 1 &rarr; **Lanjut Remedial 2** |
| 15 | `0094448607` | M. Arfal Kautsar | 30 | **30.0** | - | - | Belum Kumpul Rem 1 &rarr; **Lanjut Remedial 2** |
| 16 | `00094478877` | Tita | 30 | **30.0** | - | - | Belum Kumpul Rem 1 &rarr; **Lanjut Remedial 2** |
| 17 | `3080277728` | Ryanza Aulia Pratama | 25 | **25.0** | 51 | - | Belum Lulus Rem 1 &rarr; **Lanjut Remedial 2** |

---

## 5. STATISTIK RINGKAS PER SESI (KELAS XII-PPLG)

| ID Soal | Sesi | Kategori | Kumpul | Dinilai | Tuntas (&ge; 75) | Tertinggi | Terendah | Rata-rata (Pengumpul) |
| :-: | :--- | :--- | :-: | :-: | :-: | :-: | :-: | :-: |
| 9 | Praktikum 1 | Basis Data | 15 / 17 | 15 | 4 | 87 | 10 | 54.7 |
| 12 | Praktikum 2 | Basis Data | 15 / 17 | 15 | 0 | 54 | 18 | 34.5 |
| 14 | Remedial 1 | Basis Data | 15 / 17 | 15 | 6 | 100 | 0 | 62.3 |
| 19 | Remedial 2 | Basis Data | 16 / 17 | 16 | 6 | 99 | 4 | 61.9 |
| 7 | Praktikum 1 | Web (Laravel) | 15 / 17 | 15 | 10 | 85 | 66 | 76.0 |
| 13 | Remedial | Web (Laravel) | 6 / 17 | 6 | 0 | 58 | 27 | 42.0 |
| 8 | Praktikum 1 | Desktop (C#) | 17 / 17 | 17 | 2 | 92 | 25 | 49.4 |
| 11 | Remedial 1 *(eks P2)* | Desktop (C#) | 13 / 17 | 13 | 0 | 70 | 10 | 50.9 |
| 16 | Remedial 2 | Desktop (C#) | 0 / 17 | 0 | 0 | - | - | - |
