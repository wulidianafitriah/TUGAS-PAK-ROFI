// js/waspas.js - ROC & WASPAS Calculation Engine

class WaspasEngine {
  /**
   * Hitung Bobot Kriteria dengan ROC (Rank Order Centroid)
   * Formula: w_k = (1 / K) * sum_{i=k}^{K} (1 / i)
   * @param {Array} kriteriaList - Array objek kriteria dengan prioritas ordinal
   */
  static calculateROC(kriteriaList) {
    // Sort berdasarkan prioritas 1..K
    const sorted = [...kriteriaList].sort((a, b) => a.prioritas - b.prioritas);
    const K = sorted.length;
    
    return sorted.map((item, index) => {
      const k = index + 1; // peringkat ke-k (1-based)
      let sumHarmonic = 0;
      for (let i = k; i <= K; i++) {
        sumHarmonic += (1 / i);
      }
      const weight = sumHarmonic / K;
      return {
        ...item,
        bobot: parseFloat(weight.toFixed(4)),
        bobotPersen: (weight * 100).toFixed(1) + '%'
      };
    });
  }

  /**
   * Eksekusi Perhitungan WASPAS Lengkap
   * @param {Array} alternatifList - Data alternatif warga calon penerima bantuan
   * @param {Array} kriteriaList - Data kriteria berbobot
   * @param {number} lambda - Parameter keseimbangan (default: 0.5)
   */
  static evaluate(alternatifList, kriteriaList, lambda = 0.5) {
    if (!alternatifList || alternatifList.length === 0) return { error: 'Data alternatif kosong' };
    if (!kriteriaList || kriteriaList.length === 0) return { error: 'Data kriteria kosong' };

    // Pastikan kriteria terhitung bobot ROC
    const criteriaWithWeights = this.calculateROC(kriteriaList);

    // Cari Nilai Max dan Min untuk tiap kriteria
    const minMax = {};
    criteriaWithWeights.forEach(crit => {
      const key = crit.kode.toLowerCase();
      const values = alternatifList.map(alt => parseFloat(alt[key]) || 0);
      minMax[key] = {
        max: Math.max(...values),
        min: Math.min(...values)
      };
    });

    // 1. Matriks Normalisasi (R)
    // Benefit: r_ij = x_ij / max(x_ij)
    // Cost:    r_ij = min(x_ij) / x_ij
    const normalizedMatrix = alternatifList.map(alt => {
      const rRow = { nik: alt.nik, nama: alt.nama };
      criteriaWithWeights.forEach(crit => {
        const key = crit.kode.toLowerCase();
        const val = parseFloat(alt[key]) || 0;
        const { max, min } = minMax[key];

        let rVal = 0;
        if (crit.sifat === 'Benefit') {
          rVal = max > 0 ? (val / max) : 0;
        } else {
          // Cost
          rVal = val > 0 ? (min / val) : 0;
        }
        rRow[key] = parseFloat(rVal.toFixed(4));
      });
      return rRow;
    });

    // 2. Kalkulasi WSM (Weighted Sum Model) & WPM (Weighted Product Model)
    // Q_i^(1) = sum(r_ij * w_j)
    // Q_i^(2) = prod(r_ij ^ w_j)
    // Q_i     = lambda * Q_i^(1) + (1 - lambda) * Q_i^(2)
    const results = alternatifList.map((alt, idx) => {
      const normRow = normalizedMatrix[idx];
      let wsm = 0;
      let wpm = 1;

      criteriaWithWeights.forEach(crit => {
        const key = crit.kode.toLowerCase();
        const r_ij = normRow[key];
        const w_j = crit.bobot;

        wsm += (r_ij * w_j);
        wpm *= Math.pow(r_ij, w_j);
      });

      const q_i = (lambda * wsm) + ((1 - lambda) * wpm);

      return {
        ...alt,
        norm: normRow,
        wsm: parseFloat(wsm.toFixed(5)),
        wpm: parseFloat(wpm.toFixed(5)),
        qi: parseFloat(q_i.toFixed(5))
      };
    });

    // 3. Perankingan berdasarkan skor Q_i tertinggi ke terendah
    results.sort((a, b) => b.qi - a.qi);

    const rankedResults = results.map((item, index) => ({
      ...item,
      rank: index + 1,
      status: index < 3 ? 'Prioritas Utama (Diusulkan)' : (index < 5 ? 'Cadangan' : 'Tidak Lolos')
    }));

    return {
      criteria: criteriaWithWeights,
      minMax,
      normalizedMatrix,
      rankedResults
    };
  }
}

window.WaspasEngine = WaspasEngine;

