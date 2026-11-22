# Rencana Revisi Modul 02 Robotika: Penambahan Variabel, Konstanta, dan Struktur Percabangan

**Tanggal:** 2026-11-21  
**Topik:** Pengayaan Modul 02 Sistem Tertanam (Pengenalan Variabel, Konstanta, & Struktur Percabangan)  
**Target Berkas:** `robotics/materi-02-digital-input-pullup-pushbutton.md`  
**Sasaran Belajar:** Santri & Siswa Pemula Rekayasa Sistem Tertanam (Arduino Uno & Wokwi)

---

## 1. Analisis Kebutuhan & Tujuan Pengayaan

Sesuai instruksi pengguna, Modul 02 yang membahas Digital Input Pull-up & Tombol Tekan perlu diperkaya dengan fondasi pemrograman C++ mikrokontroler yang kokoh sebelum santri menyusun algoritma kendali robot yang lebih kompleks:
1. **Pengenalan Variabel:**
   - Konsep variabel sebagai wadah penampung data yang dinamis di memori SRAM.
   - Tipe-tipe data esensial untuk embedded systems: `bool`, `uint8_t` (byte), `int`, dan `unsigned long`.
   - Aturan penulisan, inisialisasi nilai awal, dan pembaruan (*assignment*).
2. **Pengenalan Konstanta (`const`):**
   - Konsep konstanta sebagai nilai tetap yang terkunci (*read-only*).
   - Urgensi teknis penggunaan `const uint8_t` untuk nomor pin GPIO (keamanan kode dan efisiensi memori Flash vs SRAM).
   - Komparasi komprehensif Variabel vs Konstanta dalam tabel teknis.
3. **Struktur Percabangan (Logika Pengambilan Keputusan):**
   - Peran percabangan dalam evaluasi kondisi sensorik di mikrokontroler.
   - Bentuk percabangan: `if` tunggal, `if - else` ganda, dan `if - else if - else` bertingkat.
   - Operator relasional pembanding (`==`, `!=`, `<`, `>`, `<=`, `>=`) dan jebakan umum tanda `=` vs `==`.
   - Operator logika (`&&` AND, `||` OR, `!` NOT).
4. **Contoh Praktik Langsung (*Hands-on Wokwi*):**
   - Menyediakan kode mandiri yang dapat langsung disalin dan dijalankan santri di Wokwi dengan sirkuit standar Modul 02 (Pushbutton di Pin 2 dan LED di Pin 13).
   - Praktik 1: Eksperimen Variabel Counter (Penghitung Jumlah Ketukan Tombol).
   - Praktik 2: Eksperimen Percabangan Ganda `if - else` (Kendali Lampu Sederhana).
   - Praktik 3: Eksperimen Percabangan Bertingkat `if - else if - else` (Sistem Pemilih 3 Mode Lampu: Siaga/Mati, Berkedip, dan Menyala Terang).

---

## 2. Rencana Integrasi pada Struktur Modul

- **Pada Bagian 2 (Kamus Teknis & Fondasi C++):**
  - Menambahkan Sub-bab 2.C: *Konsep & Tipe Data Variabel pada Sistem Tertanam*.
  - Menambahkan Sub-bab 2.D: *Konsep Konstanta (`const`) & Efisiensi Alokasi Memori*.
  - Menambahkan Sub-bab 2.E: *Struktur Logika Percabangan (`if`, `if-else`, `if-else if-else`) & Operator Logika*.
- **Pada Bagian 4 (Implementasi Kode Bersih Bertingkat):**
  - Mengintegrasikan kode eksperimen praktikum langsung santri untuk variabel penghitung ketukan dan percabangan multi-mode.
  - Melengkapi dengan penjelasan baris per baris (*scaffolding*), panduan langkah demi langkah, dan hasil simulasi di Wokwi.
- **Pada Bagian 8 (Ringkasan Fungsi & Refleksi):**
  - Memperbarui tabel ringkasan konsep C++ hemat memori dan pertanyaan refleksi pemahaman logika percabangan.

---

## 3. Tahapan Eksekusi
- [x] Analisis kebutuhan pedagogis santri pemula robotika.
- [x] Perancangan materi variabel, konstanta, dan percabangan dengan pendekatan lugas bebas kiasan non-teknis.
- [x] Penulisan dokumen perencanaan di `.plan/2026-11-21-revisi-modul-02-variabel-konstanta-percabangan.md`.
- [x] Buka berkas rencana otomatis via PowerShell di jendela VS Code.
- [x] Pembaruan isi materi di `robotics/materi-02-digital-input-pullup-pushbutton.md`.
- [x] Verifikasi format, penambahan 3 eksperimen hands-on santri di Wokwi, pembaruan tabel ringkasan fungsi, dan pertanyaan refleksi.

**Status Dokumen:** `Selesai Diimplementasikan` (2026-11-21)
