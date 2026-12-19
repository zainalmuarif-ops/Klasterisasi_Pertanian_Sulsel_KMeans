<p align="center">
  <img src="Image/Banner.png" width="100%">
</p>
 
<h1 align="center">🌾Klasterisasi Karakteristik Pertanian Kabupaten/Kota di Sulawesi Selatan Berdasarkan Indikator Panen dan Struktur Penggunaan Lahan dengan Algoritma K-Means</h1>
 
<p align="center"><i>Tim Penyusun : Kelompok 9</i></p>
 
---
 
# 📖 **Pendahuluan**
Proyek ini menganalisis **pengelompokan wilayah di Sulawesi Selatan** berdasarkan **karakteristik pertanian dengan indikator panen dan struktur penggunaan lahan** menggunakan metode ***K-Means***. Analisis mencakup seleksi variabel berbasis korelasi dan VIF, penentuan banyak klaster optimum dengan *silhouette score*, serta **uji kestabilan klaster dengan bootstrap** (Adjusted Rand Index).


# 💡 **Latar Belakang**

Sektor pertanian merupakan salah satu penopang utama perekonomian dan ketahanan pangan di Provinsi Sulawesi Selatan. Provinsi ini dikenal sebagai salah satu sentra produksi padi di Indonesia, sehingga ketersediaan data dan pemahaman yang baik tentang kondisi pertanian antarwilayahnya penting bagi perencanaan pembangunan. Namun, 24 kabupaten/kota di Sulawesi Selatan memiliki kondisi geografis yang sangat beragam, mulai dari dataran rendah dan pesisir, wilayah perkotaan, hingga daerah pegunungan dan kawasan hutan. Keragaman ini membuat struktur penggunaan lahan dan kinerja panen antarwilayah berbeda, sehingga kebijakan yang seragam untuk seluruh provinsi kurang tepat sasaran.

Salah satu pendekatan untuk memahami keragaman tersebut adalah analisis klaster (cluster analysis), yaitu metode pembelajaran tak terawasi (unsupervised learning) yang mengelompokkan objek berdasarkan kemiripan karakteristiknya. Wilayah yang berada dalam satu klaster memiliki karakteristik pertanian yang mirip, sedangkan wilayah pada klaster berbeda memiliki karakteristik yang berbeda. Hasil pengelompokan dapat dipakai sebagai dasar menyusun program yang disesuaikan dengan kebutuhan tiap kelompok wilayah.

Algoritma K-Means dipilih karena sederhana, efisien, dan banyak digunakan untuk data numerik. Penelitian ini mengelompokkan kabupaten/kota di Sulawesi Selatan berdasarkan indikator panen (luas panen dan produktivitas) serta struktur penggunaan lahan (tegal, ladang, perkebunan, hutan rakyat, padang rumput, dan hutan negara). Untuk menilai ketepatan dan keandalan hasilnya, klasterisasi dilengkapi dengan validasi menggunakan silhouette, perbandingan dengan hierarchical clustering metode Ward, dan uji stabilitas dengan bootstrap.

# 📄 **Rumusan Masalah**
1️⃣ Bagaimana hubungan antarindikator panen dan penggunaan lahan, dan indikator mana yang perlu dibuang karena redundan atau multikolinear? <br>
2️⃣ Berapa jumlah klaster optimal untuk mengelompokkan kabupaten/kota di Sulawesi Selatan berdasarkan karakteristik pertaniannya? <br>
3️⃣ Bagaimana komposisi dan karakteristik setiap klaster yang terbentuk dengan algoritma K-Means? <br>
4️⃣ Seberapa baik kualitas dan stabilitas klaster yang dihasilkan? <br>

# 🎯 **Tujuan**
1️⃣ Menyeleksi variabel yang layak digunakan dengan memeriksa korelasi dan multikolinearitas <br>
2️⃣ Menentukan jumlah klaster optimal menggunakan nilai rata-rata silhouette dan elbow (WSS) <br>
3️⃣ Mengelompokkan 24 kabupaten/kota dengan K-Means dan menguraikan profil setiap klaster <br>
4️⃣ Menilai kualitas klaster dengan silhouette, membandingkannya dengan metode Ward, dan mengujinya dengan bootstrap <br>

# 💎 **Manfaat**
1️⃣ ***Bagi pemerintah daerah dan instansi terkait***: menjadi masukan dalam merumuskan kebijakan pertanian, tata ruang, dan pengelolaan lahan yang disesuaikan dengan karakter tiap kelompok wilayah <br>
2️⃣ ***Bagi akademisi dan peneliti***: menjadi contoh penerapan klasterisasi dengan tahap seleksi variabel dan validasi yang lengkap dalam R <br>
3️⃣ ***Bagi penulis***: melatih penerapan metode statistika pada data nyata <br>

# ⏳ **Batasan Masalah**

Analisis mencakup 24 kabupaten/kota di Sulawesi Selatan menggunakan data pertanian tahun 2025. Variabel yang digunakan untuk klasterisasi adalah variabel terseleksi setelah pemeriksaan korelasi dan multikolinearitas. Algoritma utama yang digunakan adalah K-Means, sedangkan hierarchical clustering metode Ward hanya sebagai pembanding.

# 🧮 **Metodologi**
# 📊 **Data dan Variabel**
<table style="border: 1px solid #d0d7de; border-radius: 10px; width: 100%; background-color: #fefefe; box-shadow: 0 1px 3px rgba(0,0,0,0.08);">
  <tr>
    <td style="width: 160px; text-align: center; padding: 15px;">
      <img src="Image/Logo_BPS.png" alt="Logo BPS" width="120"><br>
    </td>
    <td style="vertical-align: middle; padding: 12px 20px; font-size: 15px;">
      📌 <b>Sumber Data:</b> Badan Pusat Statistik (BPS) – Provinsi Sulawesi Selatan<br>
      📅 <b>Publikasi:</b> Sulawesi Selatan Dalam Angka 2026<br>
      📍 <b>Unit Analisis:</b> 24 Kabupaten/Kota<br>
      🧩 <b>Variabel:</b> 11 indikator panen dan struktur penggunaan lahan (X1–X11)<br>
    </td>
  </tr>
</table>

### Variabel
| Kode  | Nama Variabel                 |
|-------|-------------------------------|
| X1    | Luas Panen                    |
| X2    | Produktivitas                 |
| X3    | Produksi Padi                 |
| X4    | Produksi Beras                |
| X5    | Tegal                         |
| X6    | Ladang                        |
| X7    | Perkebunan                    |
| X8    | Hutan Rakyat                  |
| X9    | Padang Rumput                 |
| X10   | Hutan Negara                  |
| X11   | Lahan Pertaniain Bukan Sawah  |

###  Cuplikan Data
| Kabupaten/Kota   |   X1  |   X2  |   X3  |   X4  |   X5  |   X6  |   X7  |  X8  |  X9  | X10 | X11 |
|------------------|-------|-------|-------|-------|-------|-------|-------|------|------|-----|-----|
| Kepulauan Selayar| 1877  | 43.7  | 8201  | 4706  | 7369.9| 578.7 | 32092.6 | 4808.6 | 6490 | 13217.4 | 78225.8 |
| Bulukumba        | 39833 | 52.23 | 208030 | 119375 | 27174.7 | 458 | 33660.6 | 6321.6 | 12 | 6259.3 | 78246.1 |
| Bantaeng         | 9727  | 54.47 | 52984 | 30404 | 16337.4 | 0 | 8482.4 | 774.4 | 57 | 0 | 26587.7 |
| Jeneponto        | 34291 | 48.91 | 167717 | 96242 | 26530 | 929 | 1446 | 1321 | 70 | 9920 | 42598 |
| ...              |  ...  |  ...  |  ...  |  ...  |  ...  |  ...  |  ...  | ...  | ...  | ...  | ...  |
| Toraja Utara     | 21235 | 46.16 | 98011 | 56242 | 25855 | 4305 | 3617  | 28557 | 3931 | 0 | 74956 |
| Kota Makassar    | 2102 | 50.19 | 10553 | 6055 | 504 | 93   | 0 | 0 | 3 | 0 | 3962.8 |
| Kota Parepare    | 1008 | 49.89 | 5027 | 2885 | 1443.3 | 237.2   | 74.2  | 1295.4 | 63 | 3264 | 6541.2 |
| Kota Palopo      | 3323 | 56.83 | 18884 | 10836 | 1811.3 | 800   | 3175.3   | 822 | 310 | 412 | 9520.5 |

# ✏️ **Metode yang Digunakan**

***Standardisasi dan jarak***. Data distandarisasi dengan z-score, 𝑧𝑖𝑗=(𝑥𝑖𝑗−𝑥¯𝑗)/𝑠𝑗, agar setiap variabel berada pada skala yang sama dan variabel berskala besar tidak mendominasi jarak. Kemiripan antarwilayah diukur dengan jarak Euclidean.

***Seleksi variabel***. Variabel yang berkorelasi sangat tinggi membawa informasi yang sama. Multikolinearitas diperiksa dengan korelasi dan Variance Inflation Factor (VIF), dengan nilai VIF di atas 10 dianggap serius.

***K-Means***. K-Means adalah metode klasterisasi non-hierarkis yang mengelompokkan data ke dalam 𝑘 klaster berdasarkan kedekatan jarak terhadap pusat klaster (centroid), dengan meminimalkan jumlah kuadrat jarak dalam klaster (Within Cluster Sum of Squares/WSS). Digunakan set.seed(123) dan nstart = 50 agar hasil stabil.

***Jumlah klaster dan silhouette***. Jumlah klaster ditentukan dengan rata-rata silhouette dan metode elbow (WSS). Nilai silhouette berkisar dari −1 sampai 1; nilai negatif menunjukkan objek kemungkinan lebih cocok pada klaster lain. Rata-rata di atas 0,70 menunjukkan struktur kuat, 0,50 sampai 0,70 wajar, 0,25 sampai 0,50 lemah, dan di bawah 0,25 tidak terstruktur (Kaufman & Rousseeuw, 1990).

***Pembanding dan stabilitas***. Hierarchical clustering metode Ward menjadi pembanding terhadap K-Means. Kesesuaian dua pengelompokan diukur dengan Adjusted Rand Index (ARI; 1 berarti identik, mendekati 0 berarti setara acak). Stabilitas klaster diuji dengan bootstrap: sampel diambil dengan pengembalian, dikelompokkan ulang, lalu dibandingkan dengan klaster asli menggunakan ARI.

# ⚙️ **Tahapan Analisis**
Analisis dilakukan dengan R dan paket tidyverse, readxl, cluster, factoextra, PerformanceAnalytics, mclust, fmsb, sf, dan ggrepel. Berikut step langkah analisis:
1. Input dan eksplorasi data: membaca data, ringkasan statistik, dan boxplot untuk melihat sebaran serta pencilan. <br>
2. Seleksi variabel: memeriksa matriks korelasi dan VIF, lalu membuang variabel redundan. Variabel yang dipertahankan: X1, X2, X5, X6, X7, X8, X9, dan X10. <br>
3. Standardisasi: z-score pada variabel terseleksi. <br>
4. Jarak antarobservasi: jarak Euclidean dan visualisasinya. <br>
5. Penentuan jumlah klaster: rata-rata silhouette dan elbow (WSS) untuk 𝑘=2 sampai 8. <br>
6. Klasterisasi K-Means: dengan set.seed(123) dan nstart = 50, lalu penyusunan profil klaster dan rasio terhadap rata-rata provinsi. <br>
7. Validasi: nilai silhouette per observasi dan per klaster. <br>
8. Pembanding: hierarchical clustering Ward dengan 𝑘=3 dan ARI terhadap K-Means. <br>
9. Uji stabilitas: bootstrap sebanyak 500 kali dengan ARI. <br>
10. Visualisasi dan interpretasi: peta, radar chart, barplot, boxplot per klaster, dan heatmap. <br>
