# Kerangka Awal Artikel Ilmiah (Template Jurnal SIENNA)

> [!NOTE]
> Dokumen ini adalah **kerangka awal** yang disusun berdasarkan `Template_Sienna.docx` dan `PANDUAN PENELITIAN DAN PENULISAN ARTIKEL.docx`. Seluruh bagian hasil pengujian, pembahasan, simpulan, dan daftar referensi masih berupa struktur/penanda (*placeholder*) dan **belum diisi** karena menunggu data hasil pengujian aktual serta verifikasi langsung dokumen PDF referensi.

---

## 1. Judul

**Evaluasi Fungsional dan Ketepatan Validasi Masukan pada Sistem Informasi Berbasis Web**

> *Catatan format Template SIENNA:*
> - Format: Times New Roman 15 pt, Huruf Kapital Awal Kata, Tebal, Tengah.
> - Ketentuan panjang judul SIENNA: maksimal 15 kata. *(Judul di atas mengikuti Panduan Penulisan dan saat ini berjumlah 19 kata; perlu dipertimbangkan penyingkatan jika dipersyaratkan oleh editor).*

**Identitas Penulis (sesuai Template SIENNA):**
- `Author’s Name1*, Author’s Name2, Author’s Name3` *(lengkapi nama penulis)*
- `E-mail1, E-mail2, E-mail3` *(lengkapi email)*
- `1University, Country` *(lengkapi afiliasi)*
- `*Korespondensi: [email korespondensi]`

---

## 2. Abstrak

*[Menunggu pengisian setelah hasil penelitian diperoleh]*

- **Ketentuan Template SIENNA:**
  - Bahasa: Bahasa Inggris.
  - Panjang: 200–250 kata.
  - Format: Times New Roman 11 pt, spasi 1,0, rata kanan-kiri.
- **Poin yang harus termuat:**
  1. Area disiplin dan konteks (sistem informasi administrasi desa berbasis web & pengujian perangkat lunak).
  2. Tujuan penelitian dan dasar pemilihan topik.
  3. Metodologi yang digunakan (*Black Box Testing* dengan teknik *Equivalence Partitioning* dan *Boundary Value Analysis*).
  4. Temuan utama pengujian fungsional dan validasi input *(menunggu data pengujian aktual)*.
  5. Kontribusi penelitian dan kesimpulan utama *(menunggu hasil pengujian)*.

---

## 3. Kata Kunci

*[Contoh awal sesuai Panduan Penulisan — sesuaikan dengan ketentuan bahasa abstrak/template]*

`Sistem Informasi Desa; Black Box Testing; Equivalence Partitioning; Boundary Value Analysis; Validasi Input`

> *Catatan format Template SIENNA:* Maksimal/format 5 kata atau frasa yang dipisahkan tanda titik koma (`;`).

---

## 4. PENDAHULUAN

*[Kerangka isi — TNR 12 pt, spasi 1,15]*

1. **Latar Belakang dan Konteks Masalah**
   - Pemanfaatan sistem informasi berbasis web dalam pelayanan administrasi pemerintahan desa.
   - Gambaran singkat objek penelitian: Sistem Informasi Desa Sukamaju berbasis web (fitur autentikasi, pengelolaan data kependudukan & grafik, pelayanan surat & verifikasi administrasi, serta pemeringkatan rekomendasi bantuan WASPAS).
   - Pentingnya evaluasi kesesuaian fungsional dan validasi input untuk mencegah data tidak valid tersimpan ke dalam sistem.
2. **Tinjauan Pustaka / Penelitian Terdahulu**
   - Ringkasan kajian terdahulu terkait sistem informasi pelayanan/administrasi desa dan pengujian *Black Box Testing* (*Equivalence Partitioning* dan *Boundary Value Analysis*).
   - *[Sitasi akan diisi setelah verifikasi langsung terhadap dokumen PDF referensi di folder `Referensi`].*
3. **Kesenjangan Penelitian (*Research Gap*) dan Kebaruan**
   - Kebutuhan evaluasi terstruktur pada Sistem Informasi Desa Sukamaju yang memadukan pengujian fungsional per modul dan pengujian validasi input pada field yang memiliki kelas masukan dan batas nilai/panjang tertentu.
4. **Tujuan Penelitian**
   - Mengevaluasi kesesuaian fungsional pada Sistem Informasi Desa Sukamaju menggunakan *Black Box Testing*.
   - Menguji validasi input menggunakan teknik *Equivalence Partitioning* (EP) dan *Boundary Value Analysis* (BVA) pada field yang memenuhi kriteria.
   - Mengidentifikasi ketidaksesuaian/kegagalan validasi dan merumuskan rekomendasi perbaikan.

---

## 5. METHODS

*[Kerangka isi — TNR 12 pt tegak, spasi 1,15, berbentuk paragraf naratif koheren **tanpa sub-bab**, maksimal 5% dari total halaman naskah]*

Poin-poin yang akan diuraikan secara naratif dalam paragraf:
1. **Jenis dan Pendekatan Penelitian:** Penelitian evaluatif/deskriptif dengan metode pengujian perangkat lunak *Black Box Testing*.
2. **Objek, Waktu, dan Lokasi Penelitian:** Aplikasi web Sistem Informasi Desa Sukamaju (`index.html`); *[lengkapi waktu dan lokasi pelaksanaan pengujian]*.
3. **Teknik Pengujian yang Digunakan:**
   - *Black Box Testing* untuk memeriksa kesesuaian fungsi berdasarkan masukan dan keluaran tanpa memeriksa struktur kode secara langsung.
   - *Equivalence Partitioning* (EP) untuk membagi data masukan menjadi kelas valid dan tidak valid.
   - *Boundary Value Analysis* (BVA) untuk menguji nilai pada batas minimum, maksimum, dan di sekitar batas pada field yang memiliki aturan batas.
4. **Tahapan Penelitian & Instrumen Pengujian:** Identifikasi fitur/field aplikasi, penyusunan skenario uji (ID, fitur/field, tujuan, data masukan, langkah, hasil diharapkan, hasil aktual, status *Pass/Fail*), pelaksanaan pengujian langsung pada aplikasi, serta pencatatan hasil.
5. **Teknik Analisis Data:** Analisis deskriptif komparatif antara hasil aktual dan hasil diharapkan, serta perhitungan persentase keberhasilan dan kegagalan pengujian.

---

## 6. RESULTS AND DISCUSSION

*[Kerangka isi — mencakup hingga 80% keseluruhan naskah (20–30% penyajian hasil, 50–60% diskusi). Tabel diberi judul di atas (`Tabel 1. ...`), gambar diberi judul di bawah (`Gambar 1. ...`).]*

### 6.1 Gambaran Umum Fitur dan Field Masukan Sistem Informasi Desa Sukamaju
- Ringkasan modul yang diuji pada aplikasi (Autentikasi/Registrasi, Beranda, Kependudukan & Grafik, Layanan Surat & Verifikasi Administrasi, Rekomendasi WASPAS & Ekspor PDF).
- Identifikasi field input yang memiliki aturan validasi untuk EP dan BVA.

### 6.2 Hasil Pengujian Fungsional (*Black Box Testing*)
- *[Belum diisi — menunggu eksekusi skenario pengujian aktual pada aplikasi]*
- Rencana penyajian: `Tabel 1. Hasil Pengujian Fungsional Sistem Informasi Desa Sukamaju` (ID, Modul/Fitur, Skenario Uji, Hasil Diharapkan, Hasil Aktual, Status).

### 6.3 Hasil Pengujian Validasi Input (*Equivalence Partitioning* dan *Boundary Value Analysis*)
- *[Belum diisi — menunggu eksekusi skenario EP dan BVA aktual pada aplikasi]*
- Rencana penyajian:
  - `Tabel 2. Hasil Pengujian Equivalence Partitioning` (Field, Kelas Partisi Valid/Tidak Valid, Data Uji, Hasil Diharapkan, Hasil Aktual, Status).
  - `Tabel 3. Hasil Pengujian Boundary Value Analysis` (Field, Aturan Batas, Nilai Batas Uji, Hasil Diharapkan, Hasil Aktual, Status).

### 6.4 Rekapitulasi Tingkat Keberhasilan Pengujian
- *[Belum diisi — menunggu perhitungan dari hasil pengujian aktual]*
- Perhitungan persentase keberhasilan (`Pass`) dan kegagalan (`Fail`) berdasarkan jumlah skenario yang telah diuji.

### 6.5 Pembahasan, Analisis Kegagalan, dan Rekomendasi Perbaikan
- *[Belum diisi — disusun berdasarkan temuan pengujian aktual]*
- Analisis penyebab ketidaksesuaian fungsi atau kegagalan validasi input serta dampaknya terhadap kualitas data desa.
- Perbandingan temuan dengan penelitian terdahulu yang relevan *(setelah referensi PDF diverifikasi)*.
- Rekomendasi perbaikan teknis untuk pengembangan Sistem Informasi Desa Sukamaju selanjutnya.

---

## 7. SIMPULAN

*[Belum diisi — disusun setelah seluruh hasil pengujian dan pembahasan selesai]*

- **Ketentuan Template SIENNA:**
  - Berupa paragraf ringkas yang menjawab tujuan penelitian (bukan sekadar mengulang ringkasan hasil).
  - Dapat disertai saran/rekomendasi pengembangan lanjutan.
  - Panjang bagian Simpulan (termasuk saran) maksimal 5% dari total halaman naskah.

---

## 8. REFERENSI

*[Belum diisi — daftar pustaka hanya akan mencantumkan sumber yang benar-benar dikutip dalam naskah dan telah diverifikasi langsung melalui dokumen PDF asli.]*

- **Ketentuan Template SIENNA:**
  - Gaya sitasi: **APA**.
  - Jumlah minimal: 10 referensi.
  - Komposisi: minimal 80% terbitan terkini (7 tahun terakhir) dan minimal 80% sumber primer (artikel jurnal).
  - Panjang total naskah jurnal SIENNA: 8–15 halaman (7.000–8.000 kata).
  - Penulis disarankan mengutip artikel yang relevan dari Jurnal SIENNA apabila sesuai dengan topik penelitian.
