// js/sus.js - System Usability Scale (SUS) Calculator & Questions

const SUS_QUESTIONS = [
  { id: 1, text: "Saya berpikir akan sering menggunakan sistem informasi desa ini dalam bekerja.", tone: "positive" },
  { id: 2, text: "Saya merasa sistem informasi ini terlalu rumit untuk digunakan sehari-hari.", tone: "negative" },
  { id: 3, text: "Saya merasa sistem informasi desa ini sangat mudah untuk digunakan.", tone: "positive" },
  { id: 4, text: "Saya merasa membutuhkan bantuan tenaga ahli IT untuk menggunakan sistem ini.", tone: "negative" },
  { id: 5, text: "Saya merasa fungsi-fungsi dalam sistem informasi ini terintegrasi dengan sangat baik.", tone: "positive" },
  { id: 6, text: "Saya merasa terlalu banyak hal yang tidak konsisten pada sistem ini.", tone: "negative" },
  { id: 7, text: "Saya yakin pengguna lain akan cepat memahami dan mahir menggunakan sistem ini.", tone: "positive" },
  { id: 8, text: "Saya merasa sistem ini sangat membingungkan saat pertama kali dioperasikan.", tone: "negative" },
  { id: 9, text: "Saya merasa sangat percaya diri saat mengoperasikan sistem informasi desa ini.", tone: "positive" },
  { id: 10, text: "Saya harus banyak belajar terlebih dahulu sebelum terbiasa menggunakan sistem ini.", tone: "negative" }
];

class SusCalculator {
  /**
   * Hitung Skor SUS dari 10 jawaban responden (skala 1 - 5)
   * Formula:
   * Item Ganjil: X - 1
   * Item Genap:  5 - X
   * Total Skor = sum(item) * 2.5
   * @param {Array<number>} answers - Array 10 angka integer (1 s/d 5)
   */
  static calculateScore(answers) {
    if (!answers || answers.length !== 10) {
      throw new Error("Jawaban harus berjumlah tepat 10 butir.");
    }

    let convertedSum = 0;
    const itemScores = answers.map((val, idx) => {
      const isOdd = (idx % 2 === 0); // 0-based: index 0 = item 1 (ganjil)
      const converted = isOdd ? (val - 1) : (5 - val);
      convertedSum += converted;
      return converted;
    });

    const totalScore = convertedSum * 2.5;

    // Klasifikasi Kualitatif (Bangor, Kortum, & Miller, 2008 & 2009; Sauro & Lewis, 2012)
    let adjective = "Poor";
    let grade = "F";
    let acceptability = "Not Acceptable";
    let statusClass = "text-red-600 bg-red-50";

    if (totalScore >= 85.5) {
      adjective = "Best Imaginable";
      grade = "A";
      acceptability = "Acceptable (Sangat Layak)";
      statusClass = "text-emerald-700 bg-emerald-50 border-emerald-300";
    } else if (totalScore >= 71.0) {
      adjective = "Excellent";
      grade = "B";
      acceptability = "Acceptable (Layak)";
      statusClass = "text-green-700 bg-green-50 border-green-300";
    } else if (totalScore >= 68.0) {
      adjective = "Good";
      grade = "C";
      acceptability = "Acceptable (Target Skripsi Tercapai)";
      statusClass = "text-blue-700 bg-blue-50 border-blue-300";
    } else if (totalScore >= 51.0) {
      adjective = "OK / Fair";
      grade = "D";
      acceptability = "Low Marginal (Perlu Koreksi)";
      statusClass = "text-amber-700 bg-amber-50 border-amber-300";
    } else {
      adjective = "Poor / Awful";
      grade = "F";
      acceptability = "Not Acceptable (Gagal)";
      statusClass = "text-rose-700 bg-rose-50 border-rose-300";
    }

    return {
      answers,
      itemScores,
      totalScore: parseFloat(totalScore.toFixed(1)),
      adjective,
      grade,
      acceptability,
      statusClass,
      targetReached: totalScore >= 68.0
    };
  }
}

window.SUS_QUESTIONS = SUS_QUESTIONS;
window.SusCalculator = SusCalculator;

