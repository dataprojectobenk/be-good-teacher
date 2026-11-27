# Rencana Penyusunan Soal PAS Semester Ganjil Matematika Kelas 11 (Level Mudah)

**Tanggal:** 2026-11-27  
**Jenjang / Kelas:** SMA / MA Kelas 11 (Semester Ganjil)  
**Target Berkas:**
- Lembar Soal PAS: `math/SOAL UJIAN/pas-ganjil-kelas-11.md`
- Kunci Jawaban & Pembahasan: `math/SOAL UJIAN/kunci-jawaban-pas-ganjil-kelas-11.md`

**Standar Penulisan:**
- KaTeX LaTeX murni (`$...$` dan `$$...$$`).
- Instruksi terpusat pada sub-judul bagian (anti-repetisi perintah di setiap nomor soal).
- Tanpa header `I.` / `II.` dan tanpa label judul tebal per nomor soal.
- Level Mudah: matriks $2 \times 2$ berangka bulat dengan invers berdeterminan $1$, transformasi titik sederhana, induksi deret dasar, program linear bertitik pojok bulat, dan determinan $3 \times 3$ Sarrus ramah hitung.
- Penyelesaian pembahasan menurun baris per baris (`\begin{aligned} ... \end{aligned}`).

---

## 1. Tujuan & Komposisi Soal (20 Butir)

Mencakup seluruh pokok bahasan **Semester Ganjil** pada [math/kelas-11/silabus.md](../math/kelas-11/silabus.md):

| Bagian | Jenis Soal | Cakupan Topik | Nomor Soal | Jumlah |
| :--- | :--- | :--- | :---: | :---: |
| **Bagian A** | Jawaban Singkat | Operasi Dasar Matriks ($A+B$, $2A-B$, $A^T$) | 1–3 | 3 |
| **Bagian B** | Jawaban Singkat | Determinan Matriks Ordo $2 \times 2$ | 4–6 | 3 |
| **Bagian C** | Jawaban Singkat | Perkalian Matriks | 7–8 | 2 |
| **Bagian D** | Jawaban Singkat | Invers Matriks Ordo $2 \times 2$ | 9–10 | 2 |
| **Bagian E** | Jawaban Singkat | Bayangan Titik Transformasi Geometri (Translasi & Refleksi) | 11–15 | 5 |
| **Bagian F** | Soal Uraian | Kesamaan Matriks ($2$ soal), Determinan $3 \times 3$, Transformasi Titik Berurutan, Model Program Linear ($1$ soal) | 16–20 | 5 |
| **Total** | | | **1–20** | **20** |

---

## 2. Verifikasi Kunci Jawaban
- **Bagian A (1–3):** $\begin{pmatrix} 5 & 2 \\ 0 & 11 \end{pmatrix}$, $\begin{pmatrix} 7 & -5 \\ 6 & 4 \end{pmatrix}$, $\begin{pmatrix} 4 & 2 \\ -1 & 5 \end{pmatrix}$.
- **Bagian B (4–6):** $14$, $-14$, $0$.
- **Bagian C (7–8):** $\begin{pmatrix} 2 & 7 \\ 3 & 18 \end{pmatrix}$, $\begin{pmatrix} 2 \\ 24 \end{pmatrix}$.
- **Bagian D (9–10):** $\begin{pmatrix} 2 & -5 \\ -1 & 3 \end{pmatrix}$, $\begin{pmatrix} 2 & -3 \\ -1 & 2 \end{pmatrix}$.
- **Bagian E (11–15):** $A'(7, 2)$, $B'(5, 2)$, $C'(3, 4)$, $D'(3, 4)$, $E'(2, -5)$.
- **Bagian F (16–20):**
  - 16: Kesamaan matriks: $x = 4, \; y = 5, \; x + y = 9$.
  - 17: Kesamaan matriks: $x = 3, \; y = 4, \; 2x + y = 10$.
  - 18: $\det A = 4 - 26 = -22$.
  - 19: a. $P'(5, -5)$; b. $P''(5, 5)$.
  - 20: Kendala $2x + y \le 20, \; x + y \le 10, \; x \ge 0, \; y \ge 0$; $Z = 30.000x + 20.000y$.

---

## 3. Tahapan Eksekusi
- [x] Analisis cakupan silabus Semester Ganjil Kelas 11 dan kalibrasi soal level mudah.
- [x] Penyusunan lembar soal murni PAS di `math/SOAL UJIAN/pas-ganjil-kelas-11.md`.
- [x] Penyusunan kunci jawaban dan pembahasan lengkap di `math/SOAL UJIAN/kunci-jawaban-pas-ganjil-kelas-11.md`.
- [x] Status: Selesai Diimplementasikan.
