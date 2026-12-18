# PROYEK VISUALISASI DATA DAN INFORMASI

# 1. PENGUMPULAN DAN PEMAHAMAN DATA
# 1.1 Persiapan Package
library(tidyverse)
library(readxl)

# 1.2 Import Data Jumlah Penduduk
data_penduduk <- read_excel(
  "C:/Users/surya/Downloads/Jumlah Penduduk Menurut Kabupaten_Kota di Jawa Tengah, 2023.xlsx",
  skip = 3,
  col_names = c(
    "kode_nama",
    "jumlah_penduduk"
  )
)

# 1.3 Import Data Fasilitas Kesehatan
data_faskes <- read_excel(
  "C:/Users/surya/Downloads/Jumlah Faskes di Jawa Tengah.xlsx",
  skip = 4,
  col_names = c(
    "kab_kota",
    "rs_umum",
    "rs_khusus",
    "puskesmas_inap",
    "puskesmas_non_inap",
    "klinik_pratama",
    "posyandu"
  )
)

# 1.4 Memahami Dataset Jumlah Penduduk
View(data_penduduk )
head(data_penduduk)
str(data_penduduk)
dim(data_penduduk)
names(data_penduduk)

# 1.5 Memahami Dataset Fasilitas Kesehatan
View(data_faskes)
head(data_faskes)
str(data_faskes)
dim(data_faskes)
names(data_faskes)

# 1.6 Memeriksa Jumlah Observasi dan Variabel
nrow(data_penduduk)
ncol(data_penduduk)

nrow(data_faskes)
ncol(data_faskes)

# 1.7 Melihat Ringkasan Dataset
glimpse(data_penduduk)
glimpse(data_faskes)

# 2. VALIDASI DAN PENGOLAHAN DATA
# 2.1 Pengolahan Awal Data
# Membersihkan nama kabupaten/kota pada data penduduk
data_penduduk <- data_penduduk |>
  mutate(
    kab_kota = sub(
      "^\\d+\\s*",
      "",
      kode_nama
    ),
    kab_kota = sub(
      "^Kabupaten\\s+",
      "",
      kab_kota
    ),
    kab_kota = trimws(kab_kota)
  )

# Memeriksa hasil pembersihan nama wilayah
head(data_penduduk)


# Menentukan variabel fasilitas kesehatan
variabel_fasilitas <- c(
  "rs_umum",
  "rs_khusus",
  "puskesmas_inap",
  "puskesmas_non_inap",
  "klinik_pratama",
  "posyandu"
)

# Mengubah tipe data fasilitas kesehatan menjadi numerik
data_faskes <- data_faskes |>
  mutate(
    across(
      all_of(variabel_fasilitas),
      as.numeric
    ),
    kab_kota = trimws(kab_kota)
  )

# Memeriksa hasil konversi tipe data
str(data_faskes)
colSums(is.na(data_faskes))

# 2.2 Memeriksa Kelengkapan dan Kualitas Data
# Memeriksa missing value
sapply(
  data_penduduk,
  function(x) sum(is.na(x))
)

sapply(
  data_faskes,
  function(x) sum(is.na(x))
)

# Memeriksa duplikasi seluruh baris
sum(duplicated(data_penduduk))
sum(duplicated(data_faskes))

# Memeriksa duplikasi nama kabupaten/kota
sum(duplicated(data_penduduk$kab_kota))
sum(duplicated(data_faskes$kab_kota))

# Memeriksa nilai negatif pada jumlah penduduk
sum(data_penduduk$jumlah_penduduk < 0, na.rm = TRUE)

# Memeriksa nilai negatif pada fasilitas kesehatan
sapply(
  data_faskes |>
    select(all_of(variabel_fasilitas)),
  function(x) sum(x < 0, na.rm = TRUE)
)

# 2.3 Menggabungkan Kedua Dataset
data_kesehatan <- data_penduduk |>
  dplyr::select(
    kab_kota,
    jumlah_penduduk
  ) |>
  dplyr::left_join(
    data_faskes,
    by = "kab_kota"
  )

# Melihat hasil penggabungan
head(data_kesehatan)
str(data_kesehatan)
dim(data_kesehatan)

# Memeriksa jumlah baris dan kolom
nrow(data_kesehatan)
ncol(data_kesehatan)
names(data_kesehatan)

# Memeriksa missing value setelah penggabungan
sapply(
  data_kesehatan,
  function(x) sum(is.na(x))
)

# Memeriksa nama wilayah yang tidak cocok
dplyr::anti_join(
  data_penduduk,
  data_faskes,
  by = "kab_kota"
)

# Memeriksa nama wilayah pada data fasilitas yang tidak ditemukan pada data penduduk
dplyr::anti_join(
  data_faskes,
  data_penduduk,
  by = "kab_kota"
)

# 2.4 Menghitung Jumlah Fasilitas Kesehatan
data_kesehatan <- data_kesehatan |>
  mutate(
    jumlah_fasilitas = rowSums(
      across(all_of(variabel_fasilitas)),
      na.rm = FALSE
    )
  )

# Melihat hasil perhitungan
head(data_kesehatan)

# 2.5 Menghitung Rasio Fasilitas Kesehatan
# Memeriksa jumlah penduduk nol atau negatif
sum(data_kesehatan$jumlah_penduduk <= 0, na.rm = TRUE)

# Menghitung rasio total fasilitas kesehatan per 10.000 penduduk
data_kesehatan <- data_kesehatan |>
  mutate(
    rasio_fasilitas = (
      jumlah_fasilitas / jumlah_penduduk
    ) * 10000
  )

# Menghitung rasio setiap jenis fasilitas kesehatan
data_kesehatan <- data_kesehatan |>
  mutate(
    across(
      all_of(variabel_fasilitas),
      ~ (.x / jumlah_penduduk) * 10000,
      .names = "rasio_{.col}"
    )
  )

# Melihat hasil pengolahan
head(data_kesehatan)

# 3. EKSPLORASI DAN VISUALISASI DATA
# 3.1 Statistik Deskriptif
# Memilih variabel numerik
data_numerik <- data_kesehatan |>
  dplyr::select(
    all_of(variabel_fasilitas),
    jumlah_penduduk,
    jumlah_fasilitas,
    rasio_fasilitas
  )

# Statistik deskriptif
summary(data_numerik)

# Menghitung rata-rata
sapply(
  data_numerik,
  mean,
  na.rm = TRUE
)

# Menghitung median
sapply(
  data_numerik,
  median,
  na.rm = TRUE
)

# Menghitung standar deviasi
sapply(
  data_numerik,
  sd,
  na.rm = TRUE
)

# Menghitung kuartil
sapply(
  data_numerik,
  quantile,
  na.rm = TRUE
)

# 3.2 Bar Chart Jumlah Faskes (6 jenis Faskes) Di Jawa Tengah
library(patchwork)
label_jenis <- c(
  rs_umum            = "Rumah Sakit Umum",
  rs_khusus          = "Rumah Sakit Khusus",
  puskesmas_inap     = "Puskesmas Rawat Inap",
  puskesmas_non_inap = "Puskesmas Non Rawat Inap",
  klinik_pratama     = "Klinik Pratama",
  posyandu           = "Posyandu"
)
# Menjumlahkan seluruh kabupaten/kota untuk tiap jenis faskes
total_faskes <- data_kesehatan |>
  filter(!is.na(rs_umum)) |>
  summarise(across(all_of(variabel_fasilitas), ~ sum(.x, na.rm = TRUE))) |>
  pivot_longer(everything(), names_to = "kode", values_to = "jumlah") |>
  mutate(jenis = factor(unname(label_jenis[kode]), levels = unname(label_jenis)))
total_faskes
# Warna tetap untuk tiap jenis faskes (konsisten di semua grafik)
warna_jenis <- c(
  "Rumah Sakit Umum"         = "#66C2A5",
  "Rumah Sakit Khusus"       = "#FC8D62",
  "Puskesmas Rawat Inap"     = "#8DA0CB",
  "Puskesmas Non Rawat Inap" = "#E78AC3",
  "Klinik Pratama"           = "#A6D854",
  "Posyandu"                 = "#FFD92F"
)
# Fungsi bar chart untuk data total
grafik_6jenis<- ggplot(total_faskes,
                       aes(x = reorder(jenis, -jumlah), y = jumlah, fill = jenis)) +
  geom_col(width = 0.7, show.legend = FALSE) +
  geom_text(
    aes(label = format(jumlah, big.mark = ".", decimal.mark = ",")),
    vjust = -0.5, size = 3.8, fontface = "bold"
  ) +
  scale_x_discrete(labels = scales::label_wrap(12)) +
  scale_y_log10(
    limits = c(1, 2e5),
    breaks = c(1, 10, 100, 1000, 10000, 100000),
    labels = scales::label_number(big.mark = ".", decimal.mark = ","),
    expand = expansion(mult = c(0, 0))
  ) +
  scale_fill_manual(values = warna_jenis) +
  labs(
    title    = "Perbandingan Jumlah Faskes ",
    subtitle = "Total di seluruh kabupaten/kota di Jawa Tengah tahun 2023 ",
    x = NULL, y = "Jumlah unit "
  ) +
  theme_minimal(base_size = 11) +
  theme(
    plot.title         = element_text(face = "bold", size = 13),
    plot.subtitle      = element_text(colour = "grey30"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor   = element_blank()
  )
print(grafik_6jenis)


# 3.3 Stacked Bar Chart (Komposisi Fasilitas Kesehatan)
# Memilih lima jenis fasilitas kesehatan
variabel_fasilitas_lain <- c(
  "rs_umum",
  "rs_khusus",
  "puskesmas_inap",
  "puskesmas_non_inap",
  "klinik_pratama"
)

# Mengubah data menjadi format long
data_long <- data_kesehatan |>
  dplyr::select(
    kab_kota,
    all_of(variabel_fasilitas_lain)
  ) |>
  tidyr::pivot_longer(
    cols = all_of(variabel_fasilitas_lain),
    names_to = "jenis_fasilitas",
    values_to = "jumlah"
  )

# Memilih seluruh jenis fasilitas kesehatan
data_long_semua <- data_kesehatan |>
  dplyr::select(
    kab_kota,
    all_of(variabel_fasilitas)
  ) |>
  tidyr::pivot_longer(
    cols = all_of(variabel_fasilitas),
    names_to = "jenis_fasilitas",
    values_to = "jumlah"
  )

# Membuat Stacked Bar Chart dengan Posyandu
ggplot(
  data_long_semua,
  aes(
    x = reorder(kab_kota, jumlah, FUN = sum),
    y = jumlah,
    fill = jenis_fasilitas
  )
) +
  geom_col() +
  labs(
    title = "Komposisi Fasilitas Kesehatan Menurut Kabupaten/Kota",
    subtitle = "Provinsi Jawa Tengah Tahun 2023 (Dengan Posyandu)",
    x = "Kabupaten/Kota",
    y = "Jumlah Fasilitas Kesehatan (Unit)",
    fill = "Jenis Fasilitas",
    caption = "Sumber: Data Fasilitas Kesehatan, 2023"
  ) +
  coord_flip() +
  theme_minimal()

# Membuat Stacked Bar Chart tanpa Posyandu
ggplot(
  data_long,
  aes(
    x = reorder(kab_kota, jumlah, FUN = sum),
    y = jumlah,
    fill = jenis_fasilitas
  )
) +
  geom_col() +
  labs(
    title = "Komposisi Fasilitas Kesehatan Menurut Kabupaten/Kota",
    subtitle = "Provinsi Jawa Tengah Tahun 2023 (Tanpa Posyandu)",
    x = "Kabupaten/Kota",
    y = "Jumlah Fasilitas Kesehatan (Unit)",
    fill = "Jenis Fasilitas",
    caption = "Sumber: Data Fasilitas Kesehatan, 2023"
  ) +
  coord_flip() +
  theme_minimal()

# 3.4 Scatter Plot (Hubungan Jumlah Penduduk dengan Jumlah Fasilitas Kesehatan)
ggplot(
  data_kesehatan,
  aes(
    x = jumlah_penduduk,
    y = jumlah_fasilitas
  )
) +
  geom_point(
    colour = "#D91D62",
    size = 3
  ) +
  geom_smooth(
    method = "lm",
    formula = y ~ x,
    colour = "#42529B",
    se = FALSE
  ) +
  labs(
    title = "Hubungan Jumlah Penduduk dengan Fasilitas Kesehatan",
    subtitle = "Kabupaten/Kota di Jawa Tengah Tahun 2023",
    x = "Jumlah Penduduk (Jiwa)",
    y = "Jumlah Fasilitas Kesehatan (Unit)",
    caption = "Sumber: Data Penduduk dan Fasilitas Kesehatan, 2023"
  ) +
  theme_minimal()

# 3.5 Bar Chart (Rasio Fasilitas Kesehatan per 10.000 Penduduk)
ggplot(
  data_kesehatan,
  aes(
    x = reorder(kab_kota, rasio_fasilitas),
    y = rasio_fasilitas
  )
) +
  geom_col(
    fill = "#F4A6B8"
  ) +
  labs(
    title = "Rasio Fasilitas Kesehatan per 10.000 Penduduk",
    subtitle = "Kabupaten/Kota di Jawa Tengah Tahun 2023",
    x = "Kabupaten/Kota",
    y = "Rasio Fasilitas per 10.000 Penduduk",
    caption = "Sumber: Data Penduduk dan Fasilitas Kesehatan, 2023"
  ) +
  coord_flip() +
  theme_minimal()

# 4. ANALISIS DATA
# 4.1 Menyiapkan Data untuk Analisis
data_korelasi <- data_kesehatan |>
  dplyr::select(
    jumlah_penduduk,
    jumlah_fasilitas
  ) |>
  tidyr::drop_na()

# Memeriksa jumlah observasi
nrow(data_korelasi)

# Memeriksa missing value
colSums(is.na(data_korelasi))

# Memeriksa jumlah nilai unik setiap variabel
sapply(
  data_korelasi,
  dplyr::n_distinct
)

# Memeriksa variasi data
sapply(
  data_korelasi,
  sd
)

# 4.2 Memvisualisasikan Kecenderungan Hubungan
ggplot(
  data_korelasi,
  aes(
    x = jumlah_penduduk,
    y = jumlah_fasilitas
  )
) +
  geom_point(
    colour = "#D91D62",
    size = 3
  ) +
  geom_smooth(
    method = "loess",
    se = FALSE,
    colour = "#42529B"
  ) +
  labs(
    title = "Pola Hubungan Jumlah Penduduk dan Fasilitas Kesehatan",
    subtitle = "Pemeriksaan Pola Monotonik",
    x = "Jumlah Penduduk (Jiwa)",
    y = "Jumlah Fasilitas Kesehatan (Unit)"
  ) +
  theme_minimal()

# 4.3 Melakukan Uji Korelasi Spearman
hasil_korelasi <- cor.test(
  data_korelasi$jumlah_penduduk,
  data_korelasi$jumlah_fasilitas,
  method = "spearman",
  exact = FALSE
)

# Menampilkan hasil pengujian
hasil_korelasi

# 4.4 Mengambil Hasil Pengujian
# Mengambil koefisien korelasi Spearman
koefisien_spearman <- hasil_korelasi$estimate

# Mengambil nilai signifikansi
nilai_p <- hasil_korelasi$p.value

# Menampilkan ringkasan hasil
cat(
  "Koefisien Korelasi Spearman:",
  koefisien_spearman,
  "\n"
)

cat(
  "Nilai p-value:",
  nilai_p,
  "\n"
)

cat(
  "Jumlah observasi:",
  nrow(data_korelasi),
  "\n"
)

# 4.5 Menentukan Keputusan Pengujian Hipotesis
# Menentukan taraf signifikansi
alpha <- 0.05

# Menentukan keputusan pengujian
if (nilai_p < alpha) {
  cat("Keputusan: Tolak H0\n")
  cat("Terdapat hubungan yang signifikan antara kedua variabel.\n")
} else {
  cat("Keputusan: Gagal menolak H0\n")
  cat("Tidak terdapat bukti hubungan yang signifikan antara kedua variabel.\n")
}

# 4.6 Mengurutkan Kabupaten/Kota Berdasarkan Rasio
peringkat_fasilitas <- data_kesehatan |>
  dplyr::arrange(
    dplyr::desc(rasio_fasilitas)
  ) |>
  dplyr::select(
    kab_kota,
    jumlah_penduduk,
    jumlah_fasilitas,
    rasio_fasilitas
  )

# Menampilkan hasil pengurutan
peringkat_fasilitas

# 4.7 Menghitung Koefisien Variasi Rasio Fasilitas
cv_rasio <- (
  sd(data_kesehatan$rasio_fasilitas) /
    mean(data_kesehatan$rasio_fasilitas)
) * 100

cat(
  "Koefisien Variasi Rasio Fasilitas:",
  cv_rasio,
  "%\n"
)