// js/data.js - State Manager & Initial Data

const STORAGE_KEYS = {
  WARGA: 'siak_warga_data',
  KK: 'siak_kk_data',
  KRITERIA: 'siak_kriteria_data',
  ALTERNATIF: 'siak_alternatif_data',
  SURAT: 'siak_surat_data',
  SUS: 'siak_sus_data',
  SETTINGS: 'siak_settings'
};

const INITIAL_KK = [
  { no_kk: '3201150101900001', nama_kepala: 'Bambang Sudarsono', alamat: 'Jl. Balai Desa No. 12', rt: '001', rw: '002', dusun: 'Dusun Sukamaju' },
  { no_kk: '3201150202910002', nama_kepala: 'Kuswanto Haryadi', alamat: 'Gg. Salak No. 04', rt: '002', rw: '002', dusun: 'Dusun Sukamaju' },
  { no_kk: '3201150303920003', nama_kepala: 'Maman Sulaeman', alamat: 'Jl. Persawahan RT 03', rt: '003', rw: '001', dusun: 'Dusun Margamulya' },
  { no_kk: '3201150404930004', nama_kepala: 'Junaedi Efendi', alamat: 'Kp. Babakan Hilir No. 18', rt: '001', rw: '003', dusun: 'Dusun Mekarsari' },
  { no_kk: '3201150505940005', nama_kepala: 'Dedi Supardi', alamat: 'Jl. Terusan Irigasi No. 07', rt: '002', rw: '001', dusun: 'Dusun Margamulya' }
];

const INITIAL_WARGA = [
  { nik: '3201151205750001', no_kk: '3201150101900001', nama: 'Bambang Sudarsono', tempat_lahir: 'Bogor', tgl_lahir: '1975-05-12', jk: 'Laki-laki', agama: 'Islam', status_kawin: 'Kawin', pekerjaan: 'Buruh Tani', penghasilan: 950000, pendidikan: 'SD/Sederajat', dusun: 'Dusun Sukamaju', alamat: 'Jl. Balai Desa No. 12 RT 001/002' },
  { nik: '3201152108780002', no_kk: '3201150101900001', nama: 'Siti Aminah', tempat_lahir: 'Bogor', tgl_lahir: '1978-08-21', jk: 'Perempuan', agama: 'Islam', status_kawin: 'Kawin', pekerjaan: 'IRT', penghasilan: 0, pendidikan: 'SMP/Sederajat', dusun: 'Dusun Sukamaju', alamat: 'Jl. Balai Desa No. 12 RT 001/002' },
  { nik: '3201151004820003', no_kk: '3201150202910002', nama: 'Kuswanto Haryadi', tempat_lahir: 'Bogor', tgl_lahir: '1982-04-10', jk: 'Laki-laki', agama: 'Islam', status_kawin: 'Kawin', pekerjaan: 'Pedagang Keliling', penghasilan: 1200000, pendidikan: 'SMP/Sederajat', dusun: 'Dusun Sukamaju', alamat: 'Gg. Salak No. 04 RT 002/002' },
  { nik: '3201151509790004', no_kk: '3201150303920003', nama: 'Maman Sulaeman', tempat_lahir: 'Bogor', tgl_lahir: '1979-09-15', jk: 'Laki-laki', agama: 'Islam', status_kawin: 'Kawin', pekerjaan: 'Buruh Harian', penghasilan: 750000, pendidikan: 'SD/Sederajat', dusun: 'Dusun Margamulya', alamat: 'Jl. Persawahan RT 03/001' },
  { nik: '3201150501860005', no_kk: '3201150404930004', nama: 'Junaedi Efendi', tempat_lahir: 'Bogor', tgl_lahir: '1986-01-05', jk: 'Laki-laki', agama: 'Islam', status_kawin: 'Kawin', pekerjaan: 'Pekerja Bengkel', penghasilan: 1600000, pendidikan: 'SMA/Sederajat', dusun: 'Dusun Mekarsari', alamat: 'Kp. Babakan Hilir No. 18 RT 001/003' },
  { nik: '3201151807800006', no_kk: '3201150505940005', nama: 'Dedi Supardi', tempat_lahir: 'Bogor', tgl_lahir: '1980-07-18', jk: 'Laki-laki', agama: 'Islam', status_kawin: 'Kawin', pekerjaan: 'Petani Penggarap', penghasilan: 850000, pendidikan: 'SD/Sederajat', dusun: 'Dusun Margamulya', alamat: 'Jl. Terusan Irigasi No. 07 RT 002/001' }
];

const INITIAL_KRITERIA = [
  { kode: 'C1', nama: 'Penghasilan Kepala Keluarga', sifat: 'Cost', prioritas: 1, bobot: 0.4567, satuan: 'Rupiah/Bulan' },
  { kode: 'C2', nama: 'Jumlah Tanggungan Keluarga', sifat: 'Benefit', prioritas: 2, bobot: 0.2567, satuan: 'Jiwa' },
  { kode: 'C3', nama: 'Kondisi Bangunan Tempat Tinggal', sifat: 'Cost', prioritas: 3, bobot: 0.1567, satuan: 'Skala 1-5' },
  { kode: 'C4', nama: 'Status Kepemilikan Rumah', sifat: 'Cost', prioritas: 4, bobot: 0.0900, satuan: 'Skala 1-4' },
  { kode: 'C5', nama: 'Riwayat Bantuan Sebelumnya', sifat: 'Cost', prioritas: 5, bobot: 0.0400, satuan: 'Skala 1-5' }
];

const INITIAL_ALTERNATIF = [
  { nik: '3201151205750001', nama: 'Bambang Sudarsono', c1: 950000, c2: 4, c3: 4, c4: 3, c5: 4 },
  { nik: '3201151004820003', nama: 'Kuswanto Haryadi', c1: 1200000, c2: 3, c3: 3, c4: 2, c5: 3 },
  { nik: '3201151509790004', nama: 'Maman Sulaeman', c1: 750000, c2: 5, c3: 5, c4: 4, c5: 5 },
  { nik: '3201150501860005', nama: 'Junaedi Efendi', c1: 1600000, c2: 2, c3: 2, c4: 1, c5: 2 },
  { nik: '3201151807800006', nama: 'Dedi Supardi', c1: 850000, c2: 4, c3: 4, c4: 3, c5: 5 }
];

const INITIAL_SURAT = [
  { id: 1, nomor: '470/012/DS-SKD/XI/2026', jenis: 'Surat Keterangan Domisili', nik: '3201151205750001', nama: 'Bambang Sudarsono', tgl: '2026-11-05', keperluan: 'Kelengkapan administrasi pengajuan bantuan modal usaha tani.', status: 'Selesai' },
  { id: 2, nomor: '401/015/DS-SKTM/XI/2026', jenis: 'Surat Keterangan Tidak Mampu (SKTM)', nik: '3201151509790004', nama: 'Maman Sulaeman', tgl: '2026-11-08', keperluan: 'Permohonan beasiswa pendidikan anak di tingkat SMA.', status: 'Selesai' }
];

const INITIAL_SUS = [
  { id: 1, responden: 'Suryadi, S.Kom (Kaur Perencanaan)', answers: [5,1,4,2,5,1,4,2,4,1], skor: 87.5, grade: 'A', status: 'Acceptable' },
  { id: 2, responden: 'Dewi Lestari (Staf Administrasi Pelayanan)', answers: [4,2,4,1,4,2,5,1,4,2], skor: 77.5, grade: 'B', status: 'Acceptable' }
];

class DataStore {
  static get(key, fallback) {
    const raw = localStorage.getItem(key);
    if (!raw) {
      localStorage.setItem(key, JSON.stringify(fallback));
      return fallback;
    }
    try {
      return JSON.parse(raw);
    } catch (e) {
      return fallback;
    }
  }

  static set(key, value) {
    localStorage.setItem(key, JSON.stringify(value));
  }

  static getWarga() { return this.get(STORAGE_KEYS.WARGA, INITIAL_WARGA); }
  static setWarga(data) { this.set(STORAGE_KEYS.WARGA, data); }

  static getKK() { return this.get(STORAGE_KEYS.KK, INITIAL_KK); }
  static setKK(data) { this.set(STORAGE_KEYS.KK, data); }

  static getKriteria() { return this.get(STORAGE_KEYS.KRITERIA, INITIAL_KRITERIA); }
  static setKriteria(data) { this.set(STORAGE_KEYS.KRITERIA, data); }

  static getAlternatif() { return this.get(STORAGE_KEYS.ALTERNATIF, INITIAL_ALTERNATIF); }
  static setAlternatif(data) { this.set(STORAGE_KEYS.ALTERNATIF, data); }

  static getSurat() { return this.get(STORAGE_KEYS.SURAT, INITIAL_SURAT); }
  static setSurat(data) { this.set(STORAGE_KEYS.SURAT, data); }

  static getSUS() { return this.get(STORAGE_KEYS.SUS, INITIAL_SUS); }
  static setSUS(data) { this.set(STORAGE_KEYS.SUS, data); }

  static resetAll() {
    localStorage.setItem(STORAGE_KEYS.WARGA, JSON.stringify(INITIAL_WARGA));
    localStorage.setItem(STORAGE_KEYS.KK, JSON.stringify(INITIAL_KK));
    localStorage.setItem(STORAGE_KEYS.KRITERIA, JSON.stringify(INITIAL_KRITERIA));
    localStorage.setItem(STORAGE_KEYS.ALTERNATIF, JSON.stringify(INITIAL_ALTERNATIF));
    localStorage.setItem(STORAGE_KEYS.SURAT, JSON.stringify(INITIAL_SURAT));
    localStorage.setItem(STORAGE_KEYS.SUS, JSON.stringify(INITIAL_SUS));
  }
}

window.DataStore = DataStore;

