<h1 align="center">🌾Klasterisasi Karakteristik Pertanian Kabupaten/Kota di Sulawesi Selatan Berdasarkan Indikator Panen dan Struktur Penggunaan Lahan dengan Algoritma K-Means</h1>
 
 <p align="center">
  <img src="Image/Bannerr.png" width="100%">
</p>
 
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
     <img src="Image/Sulsel Dalam Angka 2026.png" alt="Logo BPS" width="120"><br>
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

<div align="center" style="background-color:#0f1419; padding:12px; border-radius:8px; width:70%; margin:auto;">
  <img src="Image/flowchart analisis.png" style="width:80%; max-width:70px;">
</div>

# 📚 **Hasil dan Pembahasan**
# 📊 **Statistik Deskriptif**
Statistik deskriptif digunakan untuk memberikan gambaran umum mengenai sebaran data pada 24 kabupaten/kota di Provinsi Sulawesi Selatan. Berdasarkan tabel di bawah, terlihat bahwa setiap variabel memiliki nilai rata-rata dan variasi yang berbeda, sehingga menunjukkan adanya perbedaan kondisi antar wilayah dan dapat dilakukan analisis lanjutan seperti analisis klaster.

| Variabel|  N |  Mean |  Min  |   Q1   | Median |   Q3   |  Max  |
|---------|----|-------|-------|--------|--------|--------|-------|
| **X1**  | 24 | 43404 | 1008 | 15338  | 31545  | 49993  | 183673 |
| **X2**  | 24 | 51.48 | 42.93 | 47.56 | 50.04 | 54.66 | 62.79 |
| **X3**  | 24 | 227775 | 5027 | 72372 | 153601  | 259949 | 893811 |
| **X4**  | 24 | 130705 | 2885 | 41530  | 88142  | 149169  | 512901 |
| **X5**  | 24 | 20011 | 504 | 7376 | 17344  | 29529  | 70861 |
| **X6**  | 24 | 3655.6 | 0 | 548.5  | 2861.3  | 5266.5  | 10783.3 |
| **X7**  | 24 | 21638 | 0 | 6075  | 14243  | 32485  | 61312 |
| **X8**  | 24 |  10545 |  0 |  2391  |  7111  |  16513  |  28557 |
| **X9**  | 24 |  3666 |  0 |  250  |  3696  |  5640  |  16203 |
| **X10**  | 24 | 48895|  0 |  2779  |  12730  |  34869  |  412305 |
| **X11**  | 24 | 122048|  3963 |  46435  |  78351  |  125825  |  535437 |

Ringkasan di atas menunjukkan skala antarvariabel sangat berbeda: produktivitas (X2) bernilai puluhan, sedangkan luas lahan dan produksi bernilai ribuan hingga ratusan ribu. Pada sebagian besar variabel, nilai rata-rata (mean) berada di atas median dan nilai maksimum jauh melampaui kuartil ketiga. Pola ini menandakan sebaran menjulur ke kanan, yaitu sebagian kecil kabupaten/kota memiliki nilai sangat besar sehingga menarik rata-rata ke atas. Perbedaan skala dan adanya nilai ekstrem ini menjadi alasan data perlu distandarisasi sebelum dilakukan klasterisasi berbasis jarak.

# 📈 **Matriks Korelasi**
<div align="center" style="background-color:#0f1419; padding:12px; border-radius:8px; width:70%; margin:auto;">
  <img src="Image/Pearson Correlation.png" style="width:50%; max-width:40px;">
</div>
Matriks korelasi memperlihatkan adanya redundansi antarvariabel. Produksi padi (X3) dan produksi beras (X4) berkorelasi sempurna (r = 1,00), serta X3 sangat erat dengan luas panen (X1) (r = 0,99). Lahan pertanian bukan sawah (X11) juga berkorelasi sangat tinggi dengan hutan negara (X10) (r = 0,93). Sebaliknya, luas panen (X1) dan produktivitas (X2) hampir tidak berkorelasi (r = 0,17), sehingga keduanya membawa informasi yang berbeda. Histogram pada diagonal menunjukkan sebaran yang menjulur ke kanan, sejalan dengan hasil ringkasan data dan boxplot.

# 📈 **VIF (Multikolinearitas) Seluruh Variabel**
| Variabel|  Nilai VIF |
|---------|------------|
| **X1**  | 3.153000e+02 |
| **X2**  | 4.700000e+00 |
| **X3**  | 1.988784e+11|
| **X4**  | 1.988777e+11 |
| **X5**  | 6.600000e+00 |
| **X6**  | 2.900000e+00 |
| **X7**  | 1.080000e+01 | 
| **X8**  | 9.700000e+00 |
| **X9**  | 2.300000e+00 |
| **X10**  | 2.082000e+02|
| **X11**  | 3.164000e+02|

Karena X3 dan X4 berkorelasi sempurna, matriks korelasi bersifat singular atau menghasilkan VIF yang sangat besar. VIF X3 dan X4 mencapai orde 10^11, sedangkan X1, X10, dan X11 masing-masing juga di atas 200, jauh melampaui batas 10, sehingga multikolinearitas tergolong berat. Jika dibiarkan, informasi produksi dan luas panen akan terhitung berulang dan mendominasi jarak antarwilayah, sehingga klaster yang terbentuk bias terhadap dimensi tersebut.

***Variabel yang dibuang: X3, X4, X11.***

X4 (Produksi Beras): r = 1,000 dengan X3; X4 = 0,5738 × X3 pada semua baris, jadi hanya duplikat dengan faktor konversi. <br>
X3 (Produksi Padi): r = 0,99 dengan X1 dan secara definisi merupakan hasil kali luas panen (X1) dan produktivitas (X2). Informasinya sudah terwakili oleh X1 dan X2, yang justru hampir tidak berkorelasi (r = 0,17). <br>
X11 (Lahan Pertanian Bukan Sawah): merupakan total, sehingga mengulang komponennya (X5 sampai X10), dan r = 0,93 dengan X10. Komponen dipertahankan karena lebih informatif untuk membedakan karakter wilayah. <br>

***Variabel yang dipertahankan: X1, X2, X5, X6, X7, X8, X9, X10.***
| Variabel yang Terseleksi|  Nilai VIF |
|---------|------------|
| **X1**  | 3.47 |
| **X2**  | 1.68 |
| **X5**  | 3.47|
| **X6**  | 2.25|
| **X7**  | 2.52 |
| **X8**  | 3.46|
| **X9**  | 1.53| 
| **X10**  | 1.95 |

Setelah seleksi, korelasi maksimum antarvariabel adalah 0.68 dan VIF terbesar adalah 3.47. Seluruh VIF berada di bawah batas 10 (bahkan di bawah 5), sehingga tidak ada lagi masalah multikolinearitas yang serius. Karena itu K-Means dijalankan langsung pada data terstandarisasi.

# 🌏 **K-Means Clustering**
# 🧩 **Standarisasi Data**
Variabel berbeda skala sangat jauh (misalnya X2 berkisar puluhan, X10 ratusan ribu), sehingga data harus distandarisasi (z-score) sebelum K-Means.

<div align="center" style="background-color:#0f1419; padding:12px; border-radius:8px; width:70%; margin:auto;">
  <img src="Image/Boxplot.png" style="width:50%; max-width:40px;">
</div>

Setelah distandarisasi, seluruh indikator dapat dibandingkan dalam satu skala. Hampir semua variabel memiliki pencilan di sisi atas. Hutan negara (X10) menunjukkan pencilan paling jauh karena Luwu Utara dan Luwu Timur memiliki kawasan hutan negara jauh di atas wilayah lain. Variabel luas panen (X1), produksi padi (X3), dan produksi beras (X4) juga menyebar lebar karena sentra padi seperti Bone dan Wajo menghasilkan nilai yang jauh lebih tinggi dibanding kabupaten/kota lainnya. Keberadaan pencilan ini bukan kesalahan data, melainkan cerminan perbedaan struktur pertanian antarwilayah, sehingga pencilan dipertahankan dan menjadi dasar terbentuknya klaster tersendiri.

Karena sebelumnya telah dilakukan seleksi variabel maka yang digunakan setelah standarisasi adalah Variabel: X1, X2, X5, X6, X7, X8, X9, X10.

# ⛳️ **Jarak Antar Observasi**

<div align="center" style="background-color:#0f1419; padding:12px; border-radius:8px; width:70%; margin:auto;">
  <img src="Image/Jarak Antar Observasi.png" style="width:50%; max-width:40px;">
</div>

Warna biru kehijauan menunjukkan wilayah yang mirip (jarak kecil), sedangkan warna oranye-merah menunjukkan wilayah yang berbeda jauh. Luwu Utara dan Luwu Timur tampak berwarna merah terhadap hampir semua wilayah lain, tetapi relatif dekat satu sama lain. Ini menjadi indikasi awal bahwa keduanya membentuk kelompok tersendiri. Terlihat pula blok wilayah dengan jarak kecil yang mengindikasikan kelompok wilayah berlahan terbatas, serta blok lain yang berisi sentra padi

# 🏞️ **Penentuan Banyak Klaster Optimal**

| Silhouette | WSS |
|---------|-----------|
| <img src="Image/Klaster Optimum Silhouette.png" width="600"> | <img src="Image/Klaster Optimum WSS.png" width="600"> |

Pada grafik silhouette, rata-rata nilai tertinggi dicapai pada k = 3, sehingga jumlah klaster optimal menurut kriteria ini adalah tiga. Selisihnya tipis dibanding k = 5 (sekitar 0,277), k = 4 (sekitar 0,262), dan k = 2 (sekitar 0,261). Pada grafik WSS (elbow), jumlah kuadrat dalam klaster turun halus dari sekitar 128 (k = 2) ke 100 (k = 3), 82 (k = 4), dan seterusnya tanpa titik siku yang tegas. Karena itu silhouette dijadikan kriteria utama dan WSS sebagai pendukung. Pemilihan k = 3 juga masuk akal secara substansi, sebab menghasilkan tiga karakter wilayah yang mudah ditafsirkan.

| k | nilai silhouette |
|---------|-----------|
| 2 | 0.261 |
| 3 | 0.285 |
| 4 | 0.271 |
| 5 | 0.277 |
| 6 | 0.271 |
| 7 | 0.200 |
| 8 | 0.197 |

Rata-rata silhouette tertinggi jatuh pada k = 3 dengan nilai 0.285. Nilai ini menunjukkan struktur klaster yang lemah namun masih dapat diterima menurut pedoman Kaufman dan Rousseeuw (> 0,7 kuat; 0,5 sampai 0,7 wajar; 0,25 sampai 0,5 lemah). Selisih dengan k lain kecil (k = 5 sekitar 0,277; k = 4 dan k = 2 sekitar 0,26), sehingga pemilihan k = 3 lebih tepat dipandang sebagai pilihan yang paling masuk akal secara statistik dan substansi, bukan pemisahan yang sangat tegas. Nilai silhouette turun tajam pada k ≥ 7 karena klaster menjadi terlalu kecil.

# 🔖 **Pembentukan Klaster**

<div align="center" style="background-color:#0f1419; padding:12px; border-radius:8px; width:70%; margin:auto;">
  <img src="Image/Cluster Plot.png" style="width:50%; max-width:40px;">
</div>

K-Means dengan k = 3 menghasilkan tiga klaster berukuran 2, 12, dan 10 wilayah. Klaster 1 hanya berisi Luwu Utara dan Luwu Timur, klaster 2 berisi 12 wilayah berlahan terbatas, dan klaster 3 berisi 10 wilayah sentra padi dan lahan kering beragam. Rasio between_SS / total_SS sebesar 45.5% berarti sekitar separuh keragaman data dijelaskan oleh perbedaan antarklaster, sedangkan sisanya adalah keragaman di dalam klaster.

Grafik memproyeksikan data ke dua komponen utama; Dim1 menjelaskan sekitar 42,5% dan Dim2 sekitar 19,4% keragaman, jadi bersama-sama sekitar 62%. Sisa keragaman tidak tampak pada grafik, sehingga tumpang tindih antarklaster di plot dapat berbeda dari jarak sebenarnya. Ketiga klaster tampak terpisah. Klaster 1 (Luwu Utara dan Luwu Timur) berada jauh dari klaster lain karena nilai hutan negara dan perkebunan yang ekstrem. Klaster 2 dan klaster 3 lebih berdekatan, dengan sedikit daerah yang saling mendekat di perbatasan, sehingga pemisahan keduanya tidak setegas klaster 1. Klaster 3 menyebar lebih luas yang menunjukkan keragaman internal di antara sentra padi.

# 🔋 **Silhouette Score**

<div align="center" style="background-color:#0f1419; padding:12px; border-radius:8px; width:70%; margin:auto;">
  <img src="Image/Cluster Silhouette Plot.png" style="width:50%; max-width:40px;">
</div>

Rata-rata silhouette K-Means (k = 3) adalah 0.285, termasuk kategori lemah namun masih dapat diterima. Rata-rata silhouette per klaster (urutan klaster 1, 2, 3) berturut-turut adalah 0.306; 0.464; 0.066. Klaster 2 paling padat dan terpisah (sekitar 0,46). Klaster 1 (sekitar 0,31) perlu dibaca hati-hati karena hanya beranggotakan dua wilayah. Klaster 3 sangat lemah (sekitar 0,07), yang berarti anggotanya beragam dan sebagian berdekatan dengan klaster lain. Tabel terakhir menampilkan tiga wilayah bersilhouette negatif, semuanya anggota klaster 3: Maros, Sidenreng Rappang, dan Toraja Utara. Ketiganya berada di perbatasan sehingga kemungkinan lebih mirip dengan klaster lain pada sebagian indikator, dan layak dipandang sebagai wilayah transisi.

# 🏘️ **Profil Klaster**

| Klaster | Wilayah | X1 | X2 | X5 | X6 | X7 | X8 | X9 | X10 |
|---------|---------| ---| ---| ---| ---| ---| ---| ---| ---|
| 1 | Luwu Utara dan Luwu Timur | 36078 | 58.6 | 22345 | 2865 | 46569 | 17100 | 2554 | 392222 |
| 2 | Kepulauan Selayar, Bulukumba, Bantaeng, Jeneponto, Takalar, Sinjai, Pangkajene Dan Kepulauan, Barru, Soppeng, Kota Makassar, Kota Parepare, dan Kota Palopo | 20525 | 50.5 | 11489 | 1264 | 12400 | 3624 | 1110 | 10135 |
| 3 | Gowa, Maros, Bone, Wajo, Sidenreng Rappang, Pinrang, Enrekang, Luwu, Tana Toraja, dan Toraja Utara  | 72325 | 51.3 | 29769 | 6683 | 27089 | 17540 | 6956 | 26743 |

Rasio terhadap rata-rata provinsi memudahkan pembacaan karakter klaster.

***Klaster 1:*** hutan negara sekitar 8 kali dan perkebunan sekitar 2 kali rata-rata provinsi, produktivitas tertinggi (sekitar 58,6), tetapi luas panen di bawah rata-rata (rasio 0,83). <br>

***Klaster 2:*** hampir semua jenis lahan jauh di bawah rata-rata (rasio 0,2 sampai 0,6), sedangkan produktivitas mendekati rata-rata (0,98). <br>

***Klaster 3:*** luas panen sekitar 1,67 kali rata-rata provinsi, dengan ladang, padang rumput, tegal, dan hutan rakyat tertinggi atau sangat tinggi, dan produktivitas sama dengan rata-rata (1,00). <br>

# 📂 **Hierarchical Clustering (Ward) - Pembanding**
Sebagai pembanding, dilakukan hierarchical clustering dengan metode Ward pada data yang sama. Metode average dan single tidak dipakai karena cenderung membentuk satu klaster besar (efek chaining).

<div align="center" style="background-color:#0f1419; padding:12px; border-radius:8px; width:70%; margin:auto;">
  <img src="Image/Dendogram Ward.png" style="width:50%; max-width:40px;">
</div>

Dendrogram Ward yang dipotong pada k = 3 membentuk tiga kelompok. Tabel silang membandingkan keanggotaan klaster K-Means dengan Ward; sel yang terkonsentrasi pada satu kolom per baris menandakan kedua metode memberi pengelompokan yang sejalan. Hanya satu wilayah yang berbeda penempatannya, yaitu Barru: pada K-Means masuk klaster 2, sedangkan pada Ward bergabung dengan kelompok sentra padi. Nilai ARI antara K-Means dan Ward sebesar 0.842 (1 berarti identik, mendekati 0 berarti hanya sebanding dengan acak), yang menunjukkan tingkat kesepakatan tinggi antara kedua metode. Semakin tinggi kesepakatan, semakin kuat bukti bahwa struktur tiga klaster bukan artefak dari algoritma tertentu.

Jumlah klaster yang dipakai pada pembanding ini sama dengan K-Means, yaitu k = 3.

# 🪜 **Uji Stabilitas Klaster dengan Bootstrap**
Prosedurnya yakni dengan mengambil sampel bootstrap wilayah (dengan pengembalian), dan jalankan K-Means pada sampel, kemudian menetapkan seluruh 24 wilayah ke pusat klaster terdekat. Hasilnya dibandingkan dengan klaster asli memakai Adjusted Rand Index (ARI). ARI mendekati 1 berarti klaster stabil.

<div align="center" style="background-color:#0f1419; padding:12px; border-radius:8px; width:70%; margin:auto;">
  <img src="Image/Distribusi ARI Bootstrap.png" style="width:50%; max-width:40px;">
</div>

Uji bootstrap (B = 500) menghasilkan rata-rata ARI sebesar 0,649 (simpangan baku 0,232) dengan median 0,674. Sebanyak 95% nilai ARI berada pada rentang 0,244 sampai 1,000. Rata-rata dan median pada kisaran 0,5 sampai 0,8 menunjukkan stabilitas sedang. Histogram memuncak pada nilai 1,0 (keanggotaan klaster identik dengan klaster asli) dan terkonsentrasi pada rentang 0,6 sampai 0,85, tetapi memiliki ekor ke arah nilai rendah (0,2 sampai 0,5), dengan simpangan baku yang cukup besar dan rentang 95% yang lebar. Artinya pola umum klaster (pemisahan Luwu Utara dan Luwu Timur, wilayah berpotensi lahan rendah, dan sentra padi) cukup sering muncul kembali.

Sebagian ketidakstabilan berasal dari ukuran klaster 1 yang sangat kecil (hanya dua kabupaten), bukan semata dari kelemahan metode. Dengan 24 wilayah, sekitar 12% sampel bootstrap tidak memuat kedua kabupaten tersebut sama sekali ((22/24)^24 ≈ 0,12), sehingga K-Means pada sampel itu tidak dapat membentuk klaster yang sama dan ARI turun. Dengan demikian ekor nilai rendah pada histogram wajar terjadi dan tidak serta-merta berarti klasterisasi tidak layak dipercaya.

# 🎨 **Visualisasi**
# 🗺️ **Peta Klaster**

<div align="center" style="background-color:#0f1419; padding:12px; border-radius:8px; width:70%; margin:auto;">
  <img src="Image/Peta Klasterr.png" style="width:50%; max-width:40px;">
</div>

Peta menunjukkan pola spasial yang jelas. Klaster 1 (Luwu Utara dan Luwu Timur) berada berdampingan di bagian utara provinsi, sejalan dengan kawasan hutan negara dan perkebunan yang luas di wilayah tersebut. Klaster 3 (sentra padi dan lahan kering beragam) terkonsentrasi di bagian tengah hingga utara-barat, yaitu Bone, Wajo, Sidrap, Pinrang, Enrekang, Luwu, Tana Toraja, dan Toraja Utara, ditambah Gowa dan Maros di bagian selatan. Klaster 2 (potensi lahan terbatas) mencakup wilayah di ujung selatan, pesisir barat, serta kota seperti Makassar, Parepare, dan Palopo. Karakter pertanian yang mirip cenderung mengelompok secara geografis, sehingga kebijakan dapat dirancang per kawasan

# 🔮 **Radar Chart**

<div align="center" style="background-color:#0f1419; padding:12px; border-radius:8px; width:70%; margin:auto;">
  <img src="Image/Radar Chart.png" style="width:50%; max-width:40px;">
</div>

Radar chart memakai nilai terstandarisasi agar variabel berskala besar tidak mendominasi. Klaster 1 menjulur ke arah hutan negara (X10), perkebunan (X7), dan produktivitas (X2). Klaster 3 menjulur ke arah luas panen (X1), tegal (X5), ladang (X6), hutan rakyat (X8), dan padang rumput (X9). Klaster 2 membentuk area paling kecil di dekat pusat, yang berarti nilainya relatif rendah pada hampir semua indikator. Bentuk radar yang berbeda antarklaster menegaskan bahwa ketiganya memiliki profil karakteristik yang khas. Karena standardisasi dilakukan pada tiga rata-rata klaster, radar ini hanya untuk membandingkan bentuk profil, bukan besaran absolut.

# 🎲 **Barplot Klaster**

<div align="center" style="background-color:#0f1419; padding:12px; border-radius:8px; width:70%; margin:auto;">
  <img src="Image/Barplot Klaster.png" style="width:50%; max-width:40px;">
</div>

Klaster 2 adalah yang terbesar dengan 12 kabupaten/kota (50%), disusul klaster 3 dengan 10 kabupaten/kota (sekitar 42%), dan klaster 1 dengan 2 kabupaten (sekitar 8%). Sebagian besar wilayah Sulawesi Selatan berada pada kelompok berlahan terbatas atau sentra padi, sedangkan kelompok berbasis hutan dan perkebunan merupakan kasus khusus yang jumlahnya sedikit.

# 🏷️ **Boxplot per Klaster**

<div align="center" style="background-color:#0f1419; padding:12px; border-radius:8px; width:70%; margin:auto;">
  <img src="Image/Boxplot Per Klaster.png" style="width:50%; max-width:40px;">
</div>

Boxplot per variabel memperlihatkan perbedaan sebaran antarklaster. Pada X10 (hutan negara) dan X7 (perkebunan), klaster 1 berada jauh di atas klaster lain. Pada X1 (luas panen), X5, X6, dan X9, klaster 3 memiliki median tertinggi, sedangkan klaster 2 konsisten rendah. Pada X8 (hutan rakyat), klaster 1 dan klaster 3 sebanding. Pada X2 (produktivitas), kotak klaster 2 dan klaster 3 saling tumpang tindih di sekitar nilai yang hampir sama, sehingga produktivitas bukan pembeda utama kedua klaster tersebut. Klaster 1 hanya berisi dua wilayah sehingga kotaknya sangat sempit atau berupa garis dan tidak dapat dibaca sebagai sebaran. Beberapa titik pencilan tetap muncul di dalam klaster 2 dan 3, menandakan masih ada keragaman internal.

# 💥 **Heatmap**

<div align="center" style="background-color:#0f1419; padding:12px; border-radius:8px; width:70%; margin:auto;">
  <img src="Image/Heatmap Klaster.png" style="width:50%; max-width:40px;">
</div>

Heatmap menampilkan z-score tiap wilayah. Merah berarti di atas rata-rata provinsi dan biru berarti di bawah rata-rata. Blok klaster 1 tampak merah pekat pada hutan negara (X10) dan perkebunan (X7), serta pada produktivitas (X2). Blok klaster 3 didominasi warna merah pada luas panen dan jenis lahan kering (tegal, ladang, hutan rakyat, padang rumput), dengan intensitas yang bervariasi antarwilayah. Blok klaster 2 didominasi warna biru hampir di semua kolom, kecuali produktivitas yang mendekati rata-rata. Pola blok warna yang cukup konsisten dalam tiap klaster mendukung pengelompokan. Wilayah yang warnanya menyimpang dari blok, seperti Maros, Sidenreng Rappang, dan Toraja Utara pada klaster 3 (silhouette negatif), menunjukkan karakter transisi.

# 🏵️ **Ringkasan Klaster**
Ringkasan karakteristik setiap klaster berdasarkan seluruh hasil di atas:

🌳***Klaster 1, hutan negara dan perkebunan (Luwu Utara, Luwu Timur):*** hutan negara sekitar 8 kali rata-rata provinsi dan perkebunan sekitar 2 kali lipat. Produktivitas padi tertinggi (sekitar 58,6) meskipun luas panen di bawah rata-rata (rasio 0,83). Ekonomi pertaniannya bertumpu pada perkebunan dan kawasan hutan, sedangkan padi lebih intensif per hektare, bukan lebih luas. <br>

🌱***Klaster 2, potensi lahan terbatas (12 wilayah: Selayar, Bulukumba, Bantaeng, Jeneponto, Takalar, Sinjai, Pangkep, Barru, Soppeng, Makassar, Parepare, Palopo):*** hampir semua jenis lahan jauh di bawah rata-rata (rasio 0,2 sampai 0,6), sedangkan produktivitas mendekati rata-rata (0,98). Keterbatasannya ada pada luas lahan, bukan kemampuan budidaya. Kelompok ini mencakup daerah kepulauan, perkotaan, dan lahan sempit. <br>

🌾***Klaster 3, sentra padi dan lahan kering beragam (10 wilayah: Gowa, Maros, Bone, Wajo, Sidrap, Pinrang, Enrekang, Luwu, Tana Toraja, Toraja Utara):*** luas panen sekitar 1,67 kali rata-rata provinsi serta ladang, padang rumput, tegal, dan hutan rakyat tertinggi atau sangat tinggi. Produktivitas sama dengan rata-rata (1,00), jadi keunggulannya ada pada skala lahan, bukan efisiensi. <br>

📟***Temuan lintas klaster:*** produktivitas hampir tidak membedakan klaster 2 dan 3, sehingga kesenjangan antarwilayah lebih banyak berkaitan dengan ketersediaan dan jenis lahan daripada kemampuan budidaya. <br>

🎳***Kualitas dan stabilitas:*** struktur tiga klaster memiliki silhouette tertinggi pada k = 3, nilai silhouette 0,285, dengan klaster 3 paling longgar (sekitar 0,07). Kecocokan dengan Ward tinggi (ARI sekitar 0,84; hanya Barru yang berbeda) dan stabilitas bootstrap sedang (rata-rata ARI 0,649).

# 🧑🏻‍💻 **Implikasi**
Berdasarkan karakteristik klaster di atas, implikasi kebijakan yang dapat dipertimbangkan:

Klaster 1: kebijakan pangan diarahkan pada intensifikasi, bukan perluasan lahan; kebijakan tata ruang dan kehutanan lebih relevan; perlu dijaga agar ekspansi perkebunan tidak menggerus sawah. <br>

Klaster 2: peningkatan produksi lebih realistis lewat intensifikasi (varietas, irigasi, pola tanam); wilayah perkotaan secara struktural memiliki peran pertanian yang kecil; kelompok ini paling bergantung pada pasokan pangan dari klaster 3. <br>

Klaster 3: penopang produksi padi provinsi sehingga paling berdampak bila terjadi gangguan seperti kekeringan atau alih fungsi lahan; produktivitas rata-rata menyisakan ruang peningkatan hasil per hektare; keragaman lahan kering membuka peluang diversifikasi seperti peternakan atau agroforestri.

# 🔓 **Kesimpulan**
1️⃣ Dari 11 indikator awal, 8 indikator dipertahankan (X1, X2, X5, X6, X7, X8, X9, X10). X3 dan X4 dibuang karena redundan terhadap luas panen dan produktivitas (X4 hanya konversi tetap dari X3), dan X11 dibuang karena merupakan total dari komponen X5 sampai X10. Setelah seleksi tidak ada lagi multikolinearitas yang serius. <br>

2️⃣ Jumlah klaster optimal adalah tiga berdasarkan nilai rata-rata silhouette tertinggi pada k = 3 (sekitar 0,285). Nilai ini tergolong lemah dan selisihnya tipis dengan k lain, sehingga hasil bersifat indikatif. <br>

3️⃣ Algoritma K-Means membentuk tiga klaster: klaster 1 (2 wilayah: Luwu Utara dan Luwu Timur) bercirikan hutan negara dan perkebunan sangat luas dengan produktivitas tertinggi; klaster 2 (12 wilayah) bercirikan potensi lahan terbatas dengan produktivitas mendekati rata-rata; klaster 3 (10 wilayah) bercirikan sentra padi dengan luas panen dan lahan kering yang besar dengan produktivitas rata-rata. <br>

4️⃣ Perbedaan antarwilayah lebih banyak ditentukan oleh ketersediaan dan jenis lahan daripada produktivitas, karena produktivitas klaster 2 dan klaster 3 hampir sama. <br>

5️⃣ Hasil K-Means sejalan dengan Ward (ARI sekitar 0,84; hanya Barru yang berbeda), dan uji bootstrap menunjukkan stabilitas sedang (rata-rata ARI 0,649), dengan ketidakstabilan yang sebagian besar bersumber dari klaster 1 yang sangat kecil. Maros, Sidenreng Rappang, dan Toraja Utara berada di perbatasan klaster (silhouette negatif). <br>

6️⃣ Secara spasial, klaster membentuk pola kawasan yang jelas, sehingga kebijakan dapat dibedakan per kelompok: intensifikasi dan penataan ruang pada klaster 1, intensifikasi serta pengamanan pasokan pada klaster 2, dan perlindungan lahan serta peningkatan hasil per hektare pada klaster 3. <br>

### 🔍 **Keterbatasan**
Data mencakup 24 kabupaten/kota pada satu periode yakni tahun 2025, ukuran klaster 1 sangat kecil, dan K-Means peka terhadap pencilan. Penelitian lanjutan dapat membandingkan dengan K-Medoids atau DBSCAN yang lebih tahan terhadap pencilan.


# 👥 **Tim Penyusun: Kelompok 9**

<div align="center">
  <table>
    <tr>
      <td align="center">
        <img src="Image/Zain.png" width="220"><br>
        <strong>Zainal Mu'arif</strong><br>
        M0501261023
      </td>
      <td align="center">
        <img src="Image/Latifa.png" width="220"><br>
        <strong>A. Rifkah Latifa Ilham</strong><br>
        M0501261073
      </td>
      <td align="center">
        <img src="Image/Fina.png" width="220"><br>
        <strong>Asiyah Safinatunnajah</strong><br>
        M0501261010
      </td>
    </tr>
  </table>
</div>

<footer>
  <p>Lisensi: All Rights Reserved 🌐 Departement of Statistics and Data Science • IPB University, 2026</p>
</footer>
