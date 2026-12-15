-- ==============================================================================
-- SKEMA BASIS DATA: SISTEM INFORMASI DESA & REKOMENDASI PEMBERDAYAAN (WASPAS)
-- Target Platform: Supabase (PostgreSQL 15+)
-- ==============================================================================

-- 1. EXTENSIONS
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 2. TABEL KARTU KELUARGA
CREATE TABLE IF NOT EXISTS tabel_kartu_keluarga (
    no_kk VARCHAR(16) PRIMARY KEY,
    nama_kepala_keluarga VARCHAR(100) NOT NULL,
    alamat TEXT NOT NULL,
    rt VARCHAR(3) NOT NULL DEFAULT '001',
    rw VARCHAR(3) NOT NULL DEFAULT '001',
    dusun VARCHAR(50) NOT NULL,
    kode_pos VARCHAR(5) DEFAULT '12345',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW())
);

-- 3. TABEL PENDUDUK / WARGA
CREATE TABLE IF NOT EXISTS tabel_penduduk (
    nik VARCHAR(16) PRIMARY KEY,
    no_kk VARCHAR(16) REFERENCES tabel_kartu_keluarga(no_kk) ON DELETE CASCADE,
    nama_lengkap VARCHAR(150) NOT NULL,
    tempat_lahir VARCHAR(50) NOT NULL,
    tanggal_lahir DATE NOT NULL,
    jenis_kelamin VARCHAR(15) CHECK (jenis_kelamin IN ('Laki-laki', 'Perempuan')),
    agama VARCHAR(20) DEFAULT 'Islam',
    status_perkawinan VARCHAR(25) CHECK (status_perkawinan IN ('Belum Kawin', 'Kawin', 'Cerai Hidup', 'Cerai Mati')),
    pekerjaan VARCHAR(50) DEFAULT 'Petani / Buruh',
    penghasilan_bulanan NUMERIC(12, 2) DEFAULT 0,
    pendidikan_terakhir VARCHAR(30) DEFAULT 'SMA/Sederajat',
    status_dalam_keluarga VARCHAR(30) DEFAULT 'Kepala Keluarga',
    status_warga VARCHAR(20) DEFAULT 'Tetap',
    telepon VARCHAR(15),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW())
);

-- 4. TABEL KRITERIA PENILAIAN BANTUAN (ROC-WASPAS)
CREATE TABLE IF NOT EXISTS tabel_kriteria (
    id_kriteria SERIAL PRIMARY KEY,
    kode_kriteria VARCHAR(10) UNIQUE NOT NULL, -- C1, C2, C3, dst
    nama_kriteria VARCHAR(100) NOT NULL,
    sifat VARCHAR(10) NOT NULL CHECK (sifat IN ('Cost', 'Benefit')),
    prioritas_ordinal INT NOT NULL, -- 1 = Paling Penting, 2 = Berikutnya, dst
    bobot_roc NUMERIC(6, 4) DEFAULT 0,
    keterangan TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW())
);

-- 5. TABEL ALTERNATIF / PENILAIAN WARGA CALON PENERIMA BANTUAN
CREATE TABLE IF NOT EXISTS tabel_penilaian_alternatif (
    id_penilaian SERIAL PRIMARY KEY,
    nik VARCHAR(16) REFERENCES tabel_penduduk(nik) ON DELETE CASCADE,
    periode_tahun INT NOT NULL DEFAULT EXTRACT(YEAR FROM CURRENT_DATE),
    jenis_program VARCHAR(100) NOT NULL DEFAULT 'Bantuan Modal Usaha UMKM Desa',
    c1_penghasilan NUMERIC(12, 2) NOT NULL,      -- Cost (makin kecil makin prioritas)
    c2_tanggungan INT NOT NULL,                  -- Benefit (makin banyak makin prioritas)
    c3_kondisi_rumah INT NOT NULL CHECK (c3_kondisi_rumah BETWEEN 1 AND 5), -- Cost (1=Baik, 5=Sangat Rusak)
    c4_status_rumah INT NOT NULL CHECK (c4_status_rumah BETWEEN 1 AND 4),  -- Cost (1=Milik Sendiri, 4=Menumpang)
    c5_riwayat_bantuan INT NOT NULL CHECK (c5_riwayat_bantuan BETWEEN 1 AND 5), -- Cost (1=Rutin, 5=Belum Pernah)
    skor_wsm NUMERIC(8, 5),
    skor_wpm NUMERIC(8, 5),
    skor_waspas_qi NUMERIC(8, 5),
    ranking_final INT,
    status_keputusan VARCHAR(30) DEFAULT 'Kandidat', -- 'Diusulkan', 'Diterima', 'Cadangan', 'Ditolak'
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW())
);

-- 6. TABEL RIWAYAT SURAT ADMINISTRASI
CREATE TABLE IF NOT EXISTS tabel_riwayat_surat (
    id_surat SERIAL PRIMARY KEY,
    nomor_surat VARCHAR(100) UNIQUE NOT NULL,
    jenis_surat VARCHAR(50) NOT NULL, -- 'Surat Keterangan Domisili', 'SKTM', 'Surat Keterangan Usaha'
    nik_pemohon VARCHAR(16) REFERENCES tabel_penduduk(nik) ON DELETE CASCADE,
    keperluan TEXT NOT NULL,
    nama_pejabat_kades VARCHAR(100) DEFAULT 'H. Ahmad Supriyanto, S.Sos',
    jabatan_penandatangan VARCHAR(50) DEFAULT 'Kepala Desa',
    tanggal_surat DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20) DEFAULT 'Selesai',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW())
);

-- 7. TABEL EVALUASI SYSTEM USABILITY SCALE (SUS)
CREATE TABLE IF NOT EXISTS tabel_evaluasi_sus (
    id_evaluasi SERIAL PRIMARY KEY,
    nama_responden VARCHAR(100) NOT NULL,
    jabatan VARCHAR(50) NOT NULL, -- 'Kaur Umum', 'Sekretaris Desa', 'Kasi Pelayanan', dll
    q1 INT CHECK (q1 BETWEEN 1 AND 5),
    q2 INT CHECK (q2 BETWEEN 1 AND 5),
    q3 INT CHECK (q3 BETWEEN 1 AND 5),
    q4 INT CHECK (q4 BETWEEN 1 AND 5),
    q5 INT CHECK (q5 BETWEEN 1 AND 5),
    q6 INT CHECK (q6 BETWEEN 1 AND 5),
    q7 INT CHECK (q7 BETWEEN 1 AND 5),
    q8 INT CHECK (q8 BETWEEN 1 AND 5),
    q9 INT CHECK (q9 BETWEEN 1 AND 5),
    q10 INT CHECK (q10 BETWEEN 1 AND 5),
    skor_sus NUMERIC(5, 2) NOT NULL,
    kategori VARCHAR(50),
    tanggal_pengisian DATE DEFAULT CURRENT_DATE
);

-- ==============================================================================
-- DATA AWAL SIMULASI (SEED DATA)
-- ==============================================================================

-- Data Kriteria Awal & Pembobotan ROC (K=5)
-- W1 = (1 + 1/2 + 1/3 + 1/4 + 1/5)/5 = 2.2833 / 5 = 0.4567
-- W2 = (1/2 + 1/3 + 1/4 + 1/5)/5     = 1.2833 / 5 = 0.2567
-- W3 = (1/3 + 1/4 + 1/5)/5           = 0.7833 / 5 = 0.1567
-- W4 = (1/4 + 1/5)/5                 = 0.4500 / 5 = 0.0900
-- W5 = (1/5)/5                       = 0.2000 / 5 = 0.0400
INSERT INTO tabel_kriteria (kode_kriteria, nama_kriteria, sifat, prioritas_ordinal, bobot_roc, keterangan) VALUES
('C1', 'Penghasilan Bulanan Kepala Keluarga', 'Cost', 1, 0.4567, 'Makin kecil penghasilan, makin layak mendapat prioritas bantuan.'),
('C2', 'Jumlah Tanggungan Keluarga', 'Benefit', 2, 0.2567, 'Makin banyak jumlah tanggungan jiwa, makin tinggi urgensi bantuan.'),
('C3', 'Kondisi Fisik Bangunan Tempat Tinggal', 'Cost', 3, 0.1567, 'Skala 1 (Permanen/Baik) s/d 5 (Sangat Rusak/Lantai Tanah).'),
('C4', 'Status Kepemilikan Tempat Tinggal', 'Cost', 4, 0.0900, 'Skala 1 (Milik Sendiri) s/d 4 (Menumpang/Sewa).'),
('C5', 'Riwayat Penerimaan Bantuan Sebelumnya', 'Cost', 5, 0.0400, 'Skala 1 (Rutin Dapat Bantuan Lain) s/d 5 (Belum Pernah Menerima).')
ON CONFLICT (kode_kriteria) DO NOTHING;

-- Data Kartu Keluarga Simulasi
INSERT INTO tabel_kartu_keluarga (no_kk, nama_kepala_keluarga, alamat, rt, rw, dusun) VALUES
('3201150101900001', 'Bambang Sudarsono', 'Jl. Balai Desa No. 12', '001', '002', 'Dusun Sukamaju'),
('3201150202910002', 'Kuswanto Haryadi', 'Gg. Salak No. 04', '002', '002', 'Dusun Sukamaju'),
('3201150303920003', 'Maman Sulaeman', 'Jl. Persawahan RT 03', '003', '001', 'Dusun Margamulya'),
('3201150404930004', 'Junaedi Efendi', 'Kp. Babakan Hilir No. 18', '001', '003', 'Dusun Mekarsari'),
('3201150505940005', 'Dedi Supardi', 'Jl. Terusan Irigasi No. 07', '002', '001', 'Dusun Margamulya')
ON CONFLICT (no_kk) DO NOTHING;

-- Data Penduduk Simulasi
INSERT INTO tabel_penduduk (nik, no_kk, nama_lengkap, tempat_lahir, tanggal_lahir, jenis_kelamin, agama, status_perkawinan, pekerjaan, penghasilan_bulanan, pendidikan_terakhir, status_dalam_keluarga) VALUES
('3201151205750001', '3201150101900001', 'Bambang Sudarsono', 'Bogor', '1975-05-12', 'Laki-laki', 'Islam', 'Kawin', 'Buruh Tani', 950000, 'SD/Sederajat', 'Kepala Keluarga'),
('3201152108780002', '3201150101900001', 'Siti Aminah', 'Bogor', '1978-08-21', 'Perempuan', 'Islam', 'Kawin', 'Mengurus Rumah Tangga', 0, 'SMP/Sederajat', 'Istri'),
('3201151004820003', '3201150202910002', 'Kuswanto Haryadi', 'Bogor', '1982-04-10', 'Laki-laki', 'Islam', 'Kawin', 'Pedagang Keliling', 1200000, 'SMP/Sederajat', 'Kepala Keluarga'),
('3201151509790004', '3201150303920003', 'Maman Sulaeman', 'Bogor', '1979-09-15', 'Laki-laki', 'Islam', 'Kawin', 'Buruh Harian Lepas', 750000, 'SD/Sederajat', 'Kepala Keluarga'),
('3201150501860005', '3201150404930004', 'Junaedi Efendi', 'Bogor', '1986-01-05', 'Laki-laki', 'Islam', 'Kawin', 'Pekerja Bengkel', 1600000, 'SMA/Sederajat', 'Kepala Keluarga'),
('3201151807800006', '3201150505940005', 'Dedi Supardi', 'Bogor', '1980-07-18', 'Laki-laki', 'Islam', 'Kawin', 'Petani Penggarap', 850000, 'SD/Sederajat', 'Kepala Keluarga')
ON CONFLICT (nik) DO NOTHING;

-- Data Penilaian Alternatif Awal (Untuk Uji Komputasi WASPAS)
INSERT INTO tabel_penilaian_alternatif (nik, periode_tahun, jenis_program, c1_penghasilan, c2_tanggungan, c3_kondisi_rumah, c4_status_rumah, c5_riwayat_bantuan) VALUES
('3201151205750001', 2026, 'Bantuan Modal Usaha UMKM Desa', 950000, 4, 4, 3, 4),
('3201151004820003', 2026, 'Bantuan Modal Usaha UMKM Desa', 1200000, 3, 3, 2, 3),
('3201151509790004', 2026, 'Bantuan Modal Usaha UMKM Desa', 750000, 5, 5, 4, 5),
('3201150501860005', 2026, 'Bantuan Modal Usaha UMKM Desa', 1600000, 2, 2, 1, 2),
('3201151807800006', 2026, 'Bantuan Modal Usaha UMKM Desa', 850000, 4, 4, 3, 5);

