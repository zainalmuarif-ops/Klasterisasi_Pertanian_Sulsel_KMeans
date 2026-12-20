## ----setup, include=FALSE-------------------------------------------------------------------------
knitr::opts_chunk$set(echo = TRUE, warning = FALSE, message = FALSE)


## -------------------------------------------------------------------------------------------------
library(tidyverse)            # wrangling + ggplot2
library(readxl)               # baca Excel
library(cluster)              # silhouette
library(factoextra)           # visualisasi klaster
library(PerformanceAnalytics) # matriks korelasi
library(mclust)               # adjustedRandIndex (bootstrap dan perbandingan)
library(fmsb)                 # radar chart
library(scales)               # alpha()
library(writexl)              # simpan hasil


## -------------------------------------------------------------------------------------------------
# 12 kolom pertama = nama wilayah + X1..X11 (keterangan variabel di sebelah kanan tidak ikut dibaca)
tani <- read_excel("Data_Pertanian_Sulawesi_Selatan_2024_2025.xlsx",
                   sheet = "Data_Analisis", na = c("", "-")) %>%
  select(1:12) %>%
  rename(Wilayah = 1) %>%
  filter(!is.na(Wilayah)) %>%
  mutate(across(starts_with("X"), as.numeric))

stopifnot(nrow(tani) == 24)   # harus 24 kabupaten/kota
colSums(is.na(tani))          # cek data kosong
tani


## -------------------------------------------------------------------------------------------------
index <- tani %>% select(starts_with("X")) %>% as.data.frame()
rownames(index) <- tani$Wilayah
summary(index)


## -------------------------------------------------------------------------------------------------
# Data distandarisasi agar semua variabel terlihat dalam satu skala
boxplot(scale(index),
        main   = "Boxplot Indikator Pertanian (distandarisasi)",
        col    = "#F8C630",
        border = "#00796B",
        las    = 2)


## -------------------------------------------------------------------------------------------------
round(cor(index, method = "pearson"), 2)
chart.Correlation(index)


## -------------------------------------------------------------------------------------------------
kor <- cor(index, method = "pearson")
kor_tinggi <- which(abs(kor) >= 0.8 & upper.tri(kor), arr.ind = TRUE)
data.frame(Var1 = rownames(kor)[kor_tinggi[, 1]],
           Var2 = colnames(kor)[kor_tinggi[, 2]],
           r    = round(kor[kor_tinggi], 3)) %>%
  arrange(desc(abs(r)))


## -------------------------------------------------------------------------------------------------
summary(index$X4 / index$X3)


## -------------------------------------------------------------------------------------------------
vif_all <- tryCatch(
  round(diag(solve(cor(index), tol = 1e-25)), 1),
  error = function(e) "Matriks korelasi singular (X3 dan X4 berkorelasi sempurna)"
)
vif_all   # VIF > 10 = multikolinearitas tinggi


## -------------------------------------------------------------------------------------------------
data_seleksi <- index %>% dplyr::select(X1, X2, X5, X6, X7, X8, X9, X10)
cor_sel <- cor(data_seleksi, method = "pearson")
chart.Correlation(data_seleksi)

round(diag(solve(cor_sel)), 2)                           # VIF variabel terseleksi
max(abs(cor_sel[upper.tri(cor_sel)]))                    # korelasi terbesar setelah seleksi


## -------------------------------------------------------------------------------------------------
Z <- scale(data_seleksi)
round(colMeans(Z), 3)
apply(Z, 2, sd)


## -------------------------------------------------------------------------------------------------
jarak <- get_dist(Z)
fviz_dist(jarak, gradient = list(low = "#00AFBB", mid = "white", high = "#FC4E07"))


## -------------------------------------------------------------------------------------------------
set.seed(123)
fviz_nbclust(Z, kmeans, method = "silhouette", nstart = 50, k.max = 8)
fviz_nbclust(Z, kmeans, method = "wss", nstart = 50, k.max = 8)


## -------------------------------------------------------------------------------------------------
set.seed(123)
sil_k <- sapply(2:8, function(k) {
  kmk <- kmeans(Z, centers = k, nstart = 50)
  mean(silhouette(kmk$cluster, dist(Z))[, 3])
})
data.frame(k = 2:8, silhouette = round(sil_k, 3))


## -------------------------------------------------------------------------------------------------
k_final <- 3    # opsional ubah ke 4 atau 5 untuk membandingkan

set.seed(123)
km <- kmeans(Z, centers = k_final, nstart = 50)

if (k_final == 3) {
  ord <- unname(km$cluster[c("Luwu Utara", "Kota Makassar", "Bone")])
  if (length(unique(ord)) == 3) {
    km$cluster  <- match(km$cluster, ord)
    km$centers  <- km$centers[ord, ]
    km$size     <- km$size[ord]
    km$withinss <- km$withinss[ord]
  }
}
km


## -------------------------------------------------------------------------------------------------
fviz_cluster(km, data = Z, repel = TRUE)


## -------------------------------------------------------------------------------------------------
sil_km <- silhouette(km$cluster, dist(Z))
mean_sil <- mean(sil_km[, 3])
cat("Rata-rata silhouette K-Means (k =", k_final, "):", round(mean_sil, 3), "\n")
tapply(sil_km[, 3], km$cluster, mean)   # per klaster
fviz_silhouette(sil_km)

# wilayah dengan silhouette negatif (berada di perbatasan klaster)
sil_df <- data.frame(Wilayah = rownames(Z), cluster = km$cluster, sil = round(sil_km[, 3], 3))
sil_df %>% filter(sil < 0) %>% arrange(sil)


## -------------------------------------------------------------------------------------------------
hasil_km <- data.frame(tani, cluster_km = km$cluster)

# anggota tiap klaster
split(hasil_km$Wilayah, hasil_km$cluster_km)

# profil rata-rata tiap klaster (variabel terseleksi)
vars_km <- c("X1", "X2", "X5", "X6", "X7", "X8", "X9", "X10")
profil <- hasil_km %>%
  group_by(cluster_km) %>%
  summarise(n = n(), across(all_of(vars_km), ~ round(mean(.x), 1)))
profil

# rasio terhadap rata-rata seluruh Sulawesi Selatan (1,0 = sama dengan rata-rata provinsi)
rasio <- sweep(as.matrix(profil[, vars_km]), 2, colMeans(data_seleksi), "/")
rownames(rasio) <- paste0("Klaster ", profil$cluster_km)
round(rasio, 2)


## -------------------------------------------------------------------------------------------------
write_xlsx(hasil_km, "Hasil_KMeans_Pertanian_Sulsel.xlsx")


## -------------------------------------------------------------------------------------------------
hc <- hclust(dist(Z), method = "ward.D2")
fviz_dend(hc, k = k_final, rect = TRUE, cex = 0.7, main = "Dendrogram Ward")

hasil_km$cluster_hc <- cutree(hc, k = k_final)
table(K_Means = hasil_km$cluster_km, Ward = hasil_km$cluster_hc)

# kesepakatan antara K-Means dan Ward (1 = identik)
adjustedRandIndex(hasil_km$cluster_km, hasil_km$cluster_hc)


## -------------------------------------------------------------------------------------------------
assign_to_centers <- function(X, centers) {
  k <- nrow(centers)
  d <- as.matrix(dist(rbind(centers, X)))[-seq_len(k), seq_len(k)]
  max.col(-d)
}

set.seed(123)
B <- 500
ari_boot <- replicate(B, {
  idx <- sample(nrow(Z), replace = TRUE)
  kb  <- kmeans(Z[idx, ], centers = k_final, nstart = 10)
  adjustedRandIndex(assign_to_centers(Z, kb$centers), km$cluster)
})

c(rata_rata = mean(ari_boot), sd = sd(ari_boot))
quantile(ari_boot, c(0.025, 0.5, 0.975))


## -------------------------------------------------------------------------------------------------
ggplot(tibble(ARI = ari_boot), aes(ARI)) +
  geom_histogram(bins = 30, fill = "#F8C630", color = "white") +
  geom_vline(xintercept = mean(ari_boot), linetype = "dashed", color = "#F6416C", linewidth = 1) +
  labs(title = "Distribusi ARI Bootstrap (B = 500)",
       x = "Adjusted Rand Index", y = "Frekuensi") +
  theme_minimal(base_size = 13)


## -------------------------------------------------------------------------------------------------
warna <- c("#F6416C", "#F8C630", "#00E676", "#08D9D6", "#9B5DE5")[1:k_final]


## ----peta, fig.width=7, fig.height=9--------------------------------------------------------------
library(sf)

# 1. Ekstrak zip dan baca file .shp (file sampah dari zip Mac diabaikan)
cat("Folder kerja:", getwd(), "\n")
if (!file.exists("sulsel.zip")) {
  stop("sulsel.zip tidak ditemukan di folder kerja di atas. ",
       "Letakkan zip di folder yang sama dengan file .Rmd, atau ubah nama/path pada baris unzip().")
}
unzip("sulsel.zip", exdir = "shp_sulsel", overwrite = TRUE)

# cari semua .shp di dalam folder hasil ekstrak (file sampah dari zip Mac diabaikan)
f <- list.files("shp_sulsel", pattern = "\\.shp$", full.names = TRUE,
                recursive = TRUE, ignore.case = TRUE)
f <- f[!grepl("__MACOSX", f) & !startsWith(basename(f), "._")]
if (length(f) == 0) {
  stop("Tidak ada file .shp di shp_sulsel. Isi folder: ",
       paste(list.files("shp_sulsel", recursive = TRUE), collapse = "; "))
}
f   # file .shp yang dibaca
peta_sf <- st_read(f[1], quiet = TRUE) %>% st_make_valid()
nrow(peta_sf)   # harus 24
names(peta_sf)

# 2. Kunci pencocokan nama: huruf besar, tanpa awalan KABUPATEN/KOTA, tanpa kata "DAN", tanpa spasi
norm <- function(x) {
  x %>% as.character() %>% str_to_upper() %>%
    str_remove("^(KABUPATEN|KAB\\.|KOTA)\\s+") %>%
    str_remove_all("\\bDAN\\b") %>%
    str_remove_all("[^A-Z]")
}
peta_sf  <- peta_sf  %>% mutate(kunci = norm(kab_kota))
hasil_km <- hasil_km %>% mutate(kunci = norm(Wilayah))

setdiff(hasil_km$kunci, peta_sf$kunci)   # harus kosong
setdiff(peta_sf$kunci, hasil_km$kunci)   # harus kosong

# 3. Gabungkan dan petakan
peta <- peta_sf %>% left_join(hasil_km %>% select(kunci, cluster_km), by = "kunci")

# peta bersih: tanpa sumbu, grid, dan kotak (theme_void)
# label memakai ggrepel agar semua nama tampil tanpa saling menimpa
# (jika belum terpasang: install.packages("ggrepel"))
library(ggrepel)

ggplot(peta) +
  geom_sf(aes(fill = factor(cluster_km)), color = "grey25", linewidth = 0.2) +
  geom_text_repel(aes(label = str_remove(kab_kota, "^Kota "), geometry = geometry),
                  stat = "sf_coordinates", size = 2.6,
                  min.segment.length = 0, segment.color = "grey40", segment.size = 0.2,
                  max.overlaps = Inf, seed = 123) +
  scale_fill_manual(values = warna, name = "Klaster", na.value = "grey85") +
  labs(title = "Peta Klaster Karakteristik Pertanian\nKabupaten/Kota di Sulawesi Selatan (K-Means)") +
  theme_void(base_size = 11) +
  theme(plot.title = element_text(face = "bold", size = 12, hjust = 0.5),
        legend.position = "right")


## -------------------------------------------------------------------------------------------------
mean_table_km <- hasil_km %>%
  group_by(cluster_km) %>%
  summarise(across(all_of(vars_km), mean, na.rm = TRUE))

mean_table_km

# distandarisasi (z-score) agar variabel berskala besar tidak mendominasi grafik
radar_df_km <- as.data.frame(scale(mean_table_km[, -1]))
rownames(radar_df_km) <- paste0("Cluster ", mean_table_km$cluster_km)

maxs_km <- apply(radar_df_km, 2, max)
mins_km <- apply(radar_df_km, 2, min)
radar_data_km <- rbind(maxs_km, mins_km, radar_df_km)

radarchart(
  radar_data_km,
  axistype = 1,
  pcol = warna, pfcol = alpha(warna, 0.3),
  plwd = 3, plty = 1,
  cglcol = "grey80", cglty = 1, cglwd = 0.8,
  axislabcol = "grey30", vlcex = 0.9,
  title = "Radar Chart Rata-Rata Indikator Pertanian per Klaster (K-Means)"
)
legend("topright", legend = rownames(radar_data_km)[-c(1, 2)],
       bty = "n", pch = 20, col = warna, text.col = "grey20", cex = 0.9, pt.cex = 1.6)


## -------------------------------------------------------------------------------------------------
cluster_count <- table(hasil_km$cluster_km)

bp <- barplot(cluster_count,
              main = "Jumlah Kabupaten/Kota per Klaster",
              xlab = "Klaster", ylab = "Jumlah Kabupaten/Kota",
              col  = warna,
              ylim = c(0, max(cluster_count) + 2))
text(x = bp, y = cluster_count / 2, labels = cluster_count, cex = 1.2, font = 2, col = "black")


## -------------------------------------------------------------------------------------------------
data_long_km <- hasil_km %>%
  pivot_longer(cols = all_of(vars_km), names_to = "variabel", values_to = "value")

ggplot(data_long_km, aes(x = factor(cluster_km), y = value, fill = factor(cluster_km))) +
  geom_boxplot(alpha = 0.8, outlier.color = "black") +
  facet_wrap(~ variabel, scales = "free_y") +
  scale_fill_manual(values = setNames(warna, as.character(1:k_final))) +
  theme_minimal(base_size = 13) +
  labs(title = "Boxplot Variabel per Klaster (K-Means)", x = "Klaster K-Means", y = "Nilai", fill = "Klaster")


## ----fig.height=8---------------------------------------------------------------------------------
heat_long_km <- hasil_km %>%
  mutate(across(all_of(vars_km), ~ as.numeric(scale(.x)))) %>%
  pivot_longer(cols = all_of(vars_km), names_to = "variabel", values_to = "value") %>%
  arrange(cluster_km, Wilayah) %>%
  mutate(Wilayah = factor(Wilayah, levels = unique(Wilayah)),
         variabel = factor(variabel, levels = vars_km))

ggplot(heat_long_km, aes(x = variabel, y = Wilayah, fill = value)) +
  geom_tile(color = "white") +
  scale_fill_gradient2(low = "#3B82F6", mid = "#F8F9FA", high = "#F6416C", midpoint = 0, name = "Z-score") +
  facet_grid(cluster_km ~ ., scales = "free_y", space = "free_y") +
  labs(title = "Heatmap Indikator Pertanian per Kabupaten/Kota\nBerdasarkan Klaster K-Means",
       x = "Variabel", y = "Kabupaten/Kota") +
  theme_minimal(base_size = 11) +
  theme(panel.grid = element_blank(),
        axis.text.x = element_text(angle = 45, hjust = 1),
        strip.background = element_rect(fill = "#FFE082", color = NA),
        strip.text = element_text(face = "bold"))

