-- ==============================================================================
-- SKEMA BASIS DATA: APLIKASI PRESENSI QR PERANGKAT DESA
-- Target Platform: Supabase (PostgreSQL 15+)
-- Terintegrasi dengan Sistem Informasi Administrasi Kependudukan (SIAK) Desa
-- ==============================================================================

-- 1. EXTENSIONS
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 2. TABEL PERANGKAT / APARATUR DESA
CREATE TABLE IF NOT EXISTS tabel_perangkat_desa (
    id_perangkat SERIAL PRIMARY KEY,
    nik VARCHAR(16) UNIQUE REFERENCES tabel_penduduk(nik) ON DELETE CASCADE,
    nip_perangkat VARCHAR(20) UNIQUE,
    nama_lengkap VARCHAR(150) NOT NULL,
    jabatan VARCHAR(60) NOT NULL, -- 'Kepala Desa', 'Sekretaris Desa', 'Kaur Keuangan', 'Kaur Umum', 'Kasi Pelayanan', 'Kadus'
    status_kepegawaian VARCHAR(30) DEFAULT 'Perangkat Desa Aktif',
    nomor_telepon VARCHAR(16),
    device_uuid VARCHAR(100), -- Kunci unik perangkat ponsel aparatur untuk mencegah titip absen
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW())
);

-- 3. TABEL KONFIGURASI JAM KERJA & GEOFENCING KANTOR DESA
CREATE TABLE IF NOT EXISTS tabel_konfigurasi_presensi (
    id_konfigurasi SERIAL PRIMARY KEY,
    nama_instansi VARCHAR(100) DEFAULT 'Kantor Balai Desa',
    jam_masuk_mulai TIME DEFAULT '07:00:00',
    jam_masuk_normal TIME DEFAULT '07:30:00',
    jam_masuk_toleransi TIME DEFAULT '08:00:00', -- Lewat dari ini = Terlambat
    jam_pulang_normal TIME DEFAULT '15:30:00',
    latitude_kantor NUMERIC(10, 7) DEFAULT -6.597147, -- Titik tengah Balai Desa
    longitude_kantor NUMERIC(10, 7) DEFAULT 106.806039,
    radius_toleransi_meter INT DEFAULT 100, -- Radius aman GPS dalam meter
    qr_refresh_interval_detik INT DEFAULT 30, -- Refresh QR Code dinamis setiap 30 detik
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW())
);

-- 4. TABEL TOKEN QR DINAMIS (KIOS DISPLAY)
CREATE TABLE IF NOT EXISTS tabel_qr_token (
    id_token SERIAL PRIMARY KEY,
    token_hash VARCHAR(100) UNIQUE NOT NULL,
    tipe_presensi VARCHAR(10) NOT NULL CHECK (tipe_presensi IN ('MASUK', 'PULANG')),
    tanggal DATE DEFAULT CURRENT_DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()),
    expired_at TIMESTAMP WITH TIME ZONE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

-- 5. TABEL LOG TRANSAKSI PRESENSI KEHADIRAN
CREATE TABLE IF NOT EXISTS tabel_log_presensi (
    id_presensi SERIAL PRIMARY KEY,
    id_perangkat INT REFERENCES tabel_perangkat_desa(id_perangkat) ON DELETE CASCADE,
    tanggal DATE DEFAULT CURRENT_DATE,
    jam_masuk TIME,
    jam_pulang TIME,
    status_kehadiran VARCHAR(20) DEFAULT 'Tepat Waktu' CHECK (status_kehadiran IN ('Tepat Waktu', 'Terlambat', 'Izin', 'Sakit', 'Cuti', 'Alpa')),
    menit_keterlambatan INT DEFAULT 0,
    lat_masuk NUMERIC(10, 7),
    lng_masuk NUMERIC(10, 7),
    jarak_masuk_meter INT,
    lat_pulang NUMERIC(10, 7),
    lng_pulang NUMERIC(10, 7),
    jarak_pulang_meter INT,
    metode_verifikasi VARCHAR(30) DEFAULT 'QR Dinamis + GPS',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()),
    CONSTRAINT unique_perangkat_tanggal UNIQUE (id_perangkat, tanggal)
);

-- 6. TABEL PERMOHONAN IZIN, SAKIT, DAN CUTI APARATUR
CREATE TABLE IF NOT EXISTS tabel_permohonan_izin (
    id_izin SERIAL PRIMARY KEY,
    id_perangkat INT REFERENCES tabel_perangkat_desa(id_perangkat) ON DELETE CASCADE,
    jenis_permohonan VARCHAR(30) NOT NULL CHECK (jenis_permohonan IN ('Izin Pribadi', 'Sakit', 'Cuti Tahunan', 'Tugas Luar Balai Desa')),
    tanggal_mulai DATE NOT NULL,
    tanggal_selesai DATE NOT NULL,
    keterangan_alasan TEXT NOT NULL,
    lampiran_dokumen_url TEXT,
    status_persetujuan VARCHAR(20) DEFAULT 'Menunggu Verifikasi' CHECK (status_persetujuan IN ('Menunggu Verifikasi', 'Disetujui Kepala Desa', 'Ditolak')),
    catatan_kepala_desa TEXT,
    tanggal_pengajuan TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW())
);

-- ==============================================================================
-- DATA AWAL SIMULASI (SEED DATA PERANGKAT & KONFIGURASI PRESENSI)
-- ==============================================================================

-- 1. Insert Konfigurasi Awal
INSERT INTO tabel_konfigurasi_presensi (nama_instansi, jam_masuk_normal, jam_masuk_toleransi, jam_pulang_normal, latitude_kantor, longitude_kantor, radius_toleransi_meter)
VALUES ('Balai Desa Sukamaju', '07:30:00', '08:00:00', '15:30:00', -6.597147, 106.806039, 100)
ON CONFLICT DO NOTHING;

-- 2. Insert Perangkat Desa Simulasi (Menghubungkan ke NIK tabel_penduduk)
INSERT INTO tabel_perangkat_desa (nik, nip_perangkat, nama_lengkap, jabatan, status_kepegawaian, nomor_telepon) VALUES
('3201151205750001', '197505122010011001', 'Bambang Sudarsono', 'Kaur Perencanaan & Umum', 'Perangkat Desa Aktif', '081234567890'),
('3201151004820003', '198204102012011002', 'Kuswanto Haryadi', 'Sekretaris Desa', 'Perangkat Desa Aktif', '081298765432'),
('3201151509790004', '197909152015011003', 'Maman Sulaeman', 'Kasi Pelayanan & Kesejahteraan', 'Perangkat Desa Aktif', '081311223344'),
('3201150501860005', '198601052018011004', 'Junaedi Efendi', 'Kepala Urusan Keuangan', 'Perangkat Desa Aktif', '081355667788'),
('3201151807800006', '198007182019011005', 'Dedi Supardi', 'Kepala Dusun (Kadus) Margamulya', 'Perangkat Desa Aktif', '081399887766')
ON CONFLICT (nik) DO NOTHING;

-- 3. Insert Log Kehadiran Hari Ini Simulasi
INSERT INTO tabel_log_presensi (id_perangkat, tanggal, jam_masuk, status_kehadiran, menit_keterlambatan, lat_masuk, lng_masuk, jarak_masuk_meter)
VALUES
(1, CURRENT_DATE, '07:22:15', 'Tepat Waktu', 0, -6.597150, 106.806040, 12),
(2, CURRENT_DATE, '07:28:40', 'Tepat Waktu', 0, -6.597142, 106.806035, 8),
(3, CURRENT_DATE, '07:46:10', 'Terlambat', 16, -6.597155, 106.806045, 18),
(4, CURRENT_DATE, '07:15:00', 'Tepat Waktu', 0, -6.597140, 106.806030, 5)
ON CONFLICT DO NOTHING;

