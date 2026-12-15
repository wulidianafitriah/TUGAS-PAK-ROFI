# Kerangka Bagian RESULTS AND DISCUSSION (Template Jurnal SIENNA)

> [!NOTE]
> **Status Ketersediaan Bukti Pengujian:**
> - **Pengujian Fungsional Awal (*Black Box Testing*):** Tersedia catatan hasil pengujian manual awal sebanyak **17 skenario (`BB01`–`BB17`)** dengan **16 berhasil (*Pass*)**, **1 gagal (*Fail*)**, dan persentase keberhasilan awal **94,12%**.
> - **Pengujian Validasi Input (EP dan BVA):** Belum tersedia bukti pelaksanaan pengujian khusus EP dan BVA. Oleh karena itu, seluruh sel hasil aktual, status *Pass/Fail*, jumlah skenario, dan persentase untuk EP dan BVA tetap ditandai sebagai `[Data belum tersedia]` dan **tidak diisi dengan angka perkiraan**.

> [!NOTE]
> Mengacu pada `Template_Sienna.docx`, bagian **RESULTS AND DISCUSSION** mencakup hingga 80% keseluruhan naskah (sekitar 20–30% penyajian hasil dan 50–60% diskusi). Judul tabel diletakkan di atas tabel (`Tabel 1. ...`), sedangkan judul gambar diletakkan di bawah gambar (`Gambar 1. ...`).

---

## RESULTS AND DISCUSSION

### 1. Hasil Pengujian Fungsional

*(Porsi penyajian hasil: menampilkan cakupan modul yang diuji, tabel rekapitulasi skenario uji fungsional, serta perhitungan persentase keberhasilan berdasarkan skenario yang telah dieksekusi.)*

- **1.1 Ringkasan Cakupan Modul Aplikasi (`Apk informasi desa/index.html`)**
  - Modul Autentikasi & Registrasi (`screen-login`, `view-register`).
  - Modul Beranda / Dashboard (`screen-beranda`).
  - Modul Kependudukan, Filter, & Grafik Statistik (`screen-kependudukan`, `modal-tambah-warga`).
  - Modul Layanan Surat & Simulasi Verifikasi Administrasi (`screen-surat`, `modal-buat-surat`, `modal-verifikasi-surat`).
  - Modul Pemeringkatan WASPAS & Ekspor Berita Acara PDF (`screen-waspas`, `modal-detail-waspas`, `modal-ekspor-waspas`).

- **1.2 Tabel Hasil Pengujian Fungsional (*Black Box Testing* Awal)**
  - `Tabel 1. Hasil Pengujian Fungsional Awal Sistem Informasi Desa Sukamaju (BB01–BB17)` *(judul tabel di atas, TNR 11 pt, tebal, tengah)*

| ID Uji | Modul / Fitur | Tujuan Pengujian | Data Masukan | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `BB01` | Tampilan dashboard | Memastikan dashboard dapat ditampilkan dengan baik. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB02` | Daftar data penduduk | Memastikan daftar data penduduk dapat ditampilkan. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB03` | Tambah data penduduk | Memastikan sistem dapat menyimpan data penduduk baru. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB04` | Edit data penduduk | Memastikan sistem dapat memperbarui data penduduk. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB05` | Hapus data penduduk | Memastikan sistem dapat menghapus data penduduk. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB06` | Tampilan empat grafik statistik penduduk | Memastikan empat grafik statistik penduduk dapat ditampilkan. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB07` | Filter grafik statistik | Memastikan fitur filter dapat menyesuaikan tampilan grafik statistik. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB08` | Pembuatan surat pengantar | Memastikan sistem dapat membuat surat pengantar. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB09` | Edit surat | Memastikan sistem dapat memperbarui data surat. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB10` | Ekspor surat ke PDF | Memastikan surat dapat diekspor ke format PDF. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB11` | Persetujuan surat | Memastikan proses persetujuan surat dapat dijalankan. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB12` | Permintaan perbaikan surat | Memastikan proses permintaan perbaikan surat dapat dijalankan. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB13` | Tampilan pemeringkatan WASPAS | Memastikan hasil pemeringkatan WASPAS dapat ditampilkan. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB14` | Ekspor seluruh hasil pemeringkatan ke PDF | Memastikan seluruh hasil pemeringkatan dapat diekspor ke PDF. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB15` | Ekspor hasil pemeringkatan satu penduduk ke PDF | Memastikan hasil pemeringkatan satu penduduk dapat diekspor ke PDF. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB16` | Peringatan ketika formulir data penduduk dikirim dalam keadaan kosong | Memastikan sistem memberikan peringatan ketika formulir data penduduk dikirim dalam keadaan kosong. | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | Berjalan sesuai yang diharapkan | `Pass` |
| `BB17` | Validasi panjang NIK pada formulir data penduduk | Memastikan sistem menolak penyimpanan NIK yang tidak memenuhi ketentuan panjang 16 digit. | `NIK: 12345` | `[Perlu dilengkapi dari catatan pengujian]` | `[Perlu dilengkapi dari catatan pengujian]` | NIK `12345` masih dapat disimpan | `Fail` |

- **1.3 Rekapitulasi Persentase Keberhasilan Pengujian Fungsional Awal**
  - Total pengujian awal yang telah dilaksanakan (`BB01`–`BB17`): **17 skenario**
  - Jumlah skenario berstatus *Pass* (`BB01`–`BB16`): **16 skenario**
  - Jumlah skenario berstatus *Fail* (`BB17`): **1 skenario**
  - Persentase keberhasilan awal (`16 / 17 × 100%`): **94,12%**
  - Persentase kegagalan awal (`1 / 17 × 100%`): **5,88%** *(100% − 94,12%)*
  - Dokumentasi tangkapan layar eksekusi pengujian: `Gambar 1. [Judul gambar dokumentasi pengujian fungsional]` *(opsional, jika dilampirkan; judul di bawah gambar)*.
  - *Catatan:* Hasil di atas merupakan rekapitulasi **pengujian fungsional awal (*Black Box Testing*)** dan terpisah dari pengujian validasi input berbasis **EP dan BVA** yang masih menunggu pelaksanaan terstruktur.

---

### 2. Hasil Pengujian Validasi Input Menggunakan EP dan BVA

*(Menyajikan rancangan dan hasil eksekusi pengujian validasi input berdasarkan karakteristik field aktual pada `index.html`.)*

- **2.1 Hasil Pengujian *Equivalence Partitioning* (EP)**
  - Pemetaan kelas partisi *Valid* dan *Invalid* pada field yang teridentifikasi di aplikasi:
    - Formulir Registrasi (`form-register-app`): `reg-nama` (wajib), `reg-email` (format email), `reg-nik` (16 digit angka), `reg-hp` (wajib), `reg-pass` & `reg-pass-confirm` (kecocokan sandi).
    - Formulir Data Warga (`form-tambah-warga`): `input-nik`, `input-nokk`, `input-nama`, `input-jenis-kelamin` (pilihan wajib), `input-pekerjaan`, `input-warga-whatsapp` (normalisasi awalan `0` ke `62`).
    - Formulir Layanan Surat (`form-buat-surat`): `input-surat-nama`, `input-surat-nik`, `input-surat-alamat`, `input-surat-pekerjaan`, `input-surat-nomor`, `input-surat-keperluan`.
    - Formulir Verifikasi Surat (`modal-verifikasi-surat`): kewajiban pengisian `verif-catatan-input` saat keputusan `Perlu Perbaikan`, serta pembatasan hak akses (`Admin Desa` / `Kepala Desa`).
  - `Tabel 2. Hasil Pengujian Validasi Input dengan Teknik Equivalence Partitioning (EP)`

| ID Uji | Field / Form | Kelas Partisi (Valid / Invalid) | Data Masukan | Hasil yang Diharapkan | Hasil Aktual | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `[Uji-EP01]` | `[Isi sesuai field]` | `[Valid / Invalid]` | `[...]` | `[...]` | `[Data belum tersedia]` | `[Pass / Fail]` |

- **2.2 Hasil Pengujian *Boundary Value Analysis* (BVA)**
  - Pemetaan field yang memiliki batas panjang karakter teridentifikasi pada formulir aplikasi:
    - `reg-nik` pada `form-register-app`: batas 16 karakter (`maxlength="16"` dan pengecekan `nik.length < 16 || isNaN(nik)`).
    - `input-nik` dan `input-nokk` pada `form-tambah-warga`: batas maksimum 16 karakter (`maxlength="16"`).
    - `input-surat-nik` pada `form-buat-surat`: batas maksimum 16 karakter (`maxlength="16"`).
  - Variasi nilai batas yang diuji: di bawah batas minimum (*Min-1* / `< 16` karakter), tepat pada batas (*16* karakter), dan upaya melebihi batas (*Max+1* / `> 16` karakter).
  - `Tabel 3. Hasil Pengujian Validasi Input dengan Teknik Boundary Value Analysis (BVA)`

| ID Uji | Field / Form | Aturan Batas | Kondisi Uji (Min-1 / Batas / Max+1) | Data Masukan | Hasil yang Diharapkan | Hasil Aktual | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `[Uji-BVA01]` | `[NIK / No. KK]` | `16 karakter` | `[...]` | `[...]` | `[...]` | `[Data belum tersedia]` | `[Pass / Fail]` |

- **2.3 Rekapitulasi Persentase Keberhasilan Validasi Input (EP & BVA)**
  - Total skenario EP & BVA yang telah diuji: `[Data belum tersedia]`
  - Jumlah *Pass* / *Fail* dan persentase keberhasilan: `[Belum dapat dihitung — menunggu data pengujian aktual]`

---

### 3. Analisis Temuan dan Pembahasan

*(Porsi diskusi 50–60% dari total naskah sesuai `Template_Sienna.docx`: menginterpretasikan temuan pengujian aktual, membandingkan dengan literatur terverifikasi, dan menyusun rekomendasi perbaikan).*

- **3.1 Analisis Ketidaksesuaian Fungsi dan Kegagalan Validasi Input**
  - Berdasarkan hasil pengujian fungsional awal (`BB01`–`BB17`), ditemukan 1 kegagalan pada `BB17` di mana input NIK `12345` masih dapat disimpan oleh sistem. Temuan awal ini mengindikasikan adanya celah validasi panjang/format NIK pada proses penyimpanan yang perlu diuji lebih lanjut melalui skenario terstruktur EP dan BVA.
  - `[Analisis lengkap penyebab teknis, dampak terhadap integritas data kependudukan/surat/WASPAS, serta temuan tambahan akan dilengkapi setelah pengujian EP dan BVA selesai dilaksanakan]`

- **3.2 Perbandingan Temuan dengan Penelitian Terdahulu**
  - `[Disusun setelah hasil pengujian fungsional lengkap serta pengujian EP dan BVA tersedia]` — Membandingkan hasil pengujian Sistem Informasi Desa Sukamaju dengan studi sistem informasi desa (Fathoni & Maryam, 2021; Prasetya et al., 2026; Simanjuntak et al., 2026; Sutedi & Permana, 2025) serta studi kombinasi EP dan BVA dalam mendeteksi cacat validasi input (Putri et al., 2025; Rahmawati et al., 2023) dan evaluasi kesesuaian fungsional berbasis *Black Box* (Nafa et al., 2026).

- **3.3 Rekomendasi Perbaikan Aplikasi**
  - Berdasarkan temuan awal `BB17`, perlu ditambahkan validasi ketat untuk memastikan NIK harus terdiri dari 16 digit numerik sebelum data disimpan.
  - `[Rekomendasi perbaikan lanjutan akan dilengkapi berdasarkan seluruh temuan Fail setelah pengujian EP dan BVA dilaksanakan]`
