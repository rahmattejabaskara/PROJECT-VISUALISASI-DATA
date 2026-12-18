# Analisis Ketimpangan Ketersediaan Fasilitas Kesehatan Berdasarkan Jumlah Penduduk Antar Kabupaten/Kota di Provinsi Jawa Tengah Tahun 2023

Proyek Mata Kuliah **Visualisasi Data dan Informasi** — Kelompok A2  
Dosen Pengampu: Lutfiah Maharani Siniwi, S.Stat., M.Stat.  
Program Studi Statistika, Fakultas MIPA, Universitas Jenderal Soedirman

---

## Deskripsi Singkat Proyek

Fasilitas kesehatan merupakan fondasi pelayanan kesehatan. Provinsi Jawa Tengah terdiri atas 29 kabupaten dan 6 kota dengan karakteristik yang berbeda-beda, sehingga jumlah dan jenis fasilitas kesehatannya pun tidak sama. Proyek ini menggambarkan bagaimana fasilitas kesehatan tersedia dan bervariasi antarwilayah di Jawa Tengah pada tahun 2023.

Enam jenis fasilitas kesehatan yang dianalisis:

1. Rumah Sakit Umum
2. Rumah Sakit Khusus
3. Puskesmas Rawat Inap
4. Puskesmas Non Rawat Inap
5. Klinik Pratama
6. Posyandu

### Tujuan Proyek

- Menggambarkan jumlah, komposisi, dan persebaran enam jenis fasilitas kesehatan.
- Menganalisis hubungan jumlah penduduk dengan jumlah fasilitas kesehatan melalui korelasi Spearman.
- Mengetahui ketersediaan fasilitas kesehatan per 10.000 penduduk.
- Mengukur variasi rasio antarwilayah dengan koefisien variasi.

### Metode

| Tahap | Isi |
|---|---|
| Visualisasi | Bar chart jumlah fasilitas (skala logaritmik), stacked bar chart komposisi (dengan dan tanpa Posyandu), scatter plot hubungan penduduk–fasilitas, bar chart rasio fasilitas per 10.000 penduduk |
| Analisis statistik | Statistik deskriptif, korelasi Spearman, perhitungan rasio fasilitas per 10.000 penduduk, pemeringkatan kabupaten/kota, koefisien variasi |

### Ringkasan Temuan

- Posyandu mendominasi dengan rata-rata 1.427,63 unit per wilayah; Rumah Sakit Khusus paling sedikit (rata-rata 1,29 unit), dan ada wilayah yang tidak memilikinya.
- Jumlah penduduk dan jumlah fasilitas berhubungan positif, kuat, dan signifikan (rs = 0,739; p-value = 3,9 × 10⁻⁷). Hubungan ini bukan hubungan sebab-akibat.
- Rasio fasilitas per 10.000 penduduk berkisar 8,45 (Kota Tegal) sampai 21,73 (Purworejo), rata-rata 14,55.
- Jumlah fasilitas yang besar belum tentu menghasilkan rasio yang tinggi (contoh: Kabupaten Magelang dengan 2.554 fasilitas berrasio 19,2, sedangkan Purworejo dengan 1.713 fasilitas berrasio 21,7).
- Koefisien variasi rasio sebesar 24,78% menunjukkan ketersediaan fasilitas kesehatan belum seragam antarwilayah.

---

## Tujuan SDGs yang Dipilih

**SDG 3 — Kehidupan Sehat dan Sejahtera, Target 3.8 (Cakupan Kesehatan Universal).**

Target ini menekankan akses terhadap pelayanan kesehatan esensial yang berkualitas bagi semua orang. Ketersediaan fasilitas kesehatan merupakan salah satu aspek pendukungnya. Hasil proyek ini menjadi gambaran awal, namun belum cukup untuk menilai pemerataan akses dan kualitas layanan.

---

## Anggota Kelompok

| No | Nama | NIM | GitHub |
|---|---|---|---|
| 1 | Rahmat Teja Baskara | K1D025006 | [@rahmattejabaskara](https://github.com/rahmattejabaskara) |
| 2 | Erga Selviana Dewi | K1D025018 | [@ergadewi-source](https://github.com/ergadewi-source) |
| 3 | Pradnya Ayu Areta | K1D025020 | [@ayuareta07-byte](https://github.com/ayuareta07-byte) |
| 4 | Naufal Luqyana Athollah | K1D025086 | [@Luqyana79](https://github.com/Luqyana79) |
| 5 | Safira Aulia | K1D025103 | [@safira-aulia](https://github.com/safira-aulia) |

---

## Struktur Repositori

```
PROJECT-VISUALISASI-DATA/
├── README.md        # Dokumen ini
├── Dataset/         # Data sumber (BPS Provinsi Jawa Tengah, 2023)
│   ├── Jumlah Penduduk Menurut Kabupaten_Kota di Jawa Tengah, 2023 (1).xlsx
│   └── Jumlah Faskes di Jawa Tengah.xlsx
├── Sintaks R/       # Skrip R
│   └── PROJECT VISUALISASI DATA.R
├── Laporan Projek/  # Laporan proyek
│   └── LAPORAN_PROJEK_AKHIR_VISDAT.pdf
├── Poster/          # Poster proyek
│   └── Poster A2.pdf
└── Presentasi/      # Slide presentasi
    └── Presentasi Kelompok 2.pdf
```

| Folder | Isi |
|---|---|
| `Dataset` | Dua berkas Excel dari BPS Provinsi Jawa Tengah (2023), masing-masing memuat 35 kabupaten/kota |
| `Sintaks R` | `PROJECT VISUALISASI DATA.R`, skrip R untuk import, pengolahan, visualisasi, dan analisis data |
| `Laporan Projek` | `LAPORAN_PROJEK_AKHIR_VISDAT.pdf` |
| `Poster` | `Poster A2.pdf` |
| `Presentasi` | `Presentasi Kelompok 2.pdf` |

### Alur Skrip `PROJECT VISUALISASI DATA.R`

| Bagian | Isi |
|---|---|
| 1 | Pengumpulan dan pemahaman data (import dan pemeriksaan struktur dataset) |
| 2 | Validasi dan pengolahan data (pembersihan nama wilayah, konversi tipe data, cek missing value/duplikasi, penggabungan dataset, hitung total fasilitas dan rasio per 10.000 penduduk) |
| 3 | Eksplorasi dan visualisasi data (statistik deskriptif dan empat jenis grafik) |
| 4 | Analisis data (korelasi Spearman, pemeringkatan rasio, koefisien variasi) |

---

## Petunjuk Menjalankan Kode R

### 1. Prasyarat

- R versi 4.1 atau lebih baru (skrip memakai operator pipe bawaan `|>`)
- RStudio (disarankan)

### 2. Instal package

```r
install.packages(c("tidyverse", "readxl", "patchwork"))
```

### 3. Siapkan data dan atur path

Pada skrip, path berkas masih menggunakan lokasi komputer penyusun (`D:/Downloads/...`). Ubah dua baris berikut agar mengarah ke folder `Dataset/`:

```r
# Bagian 1.2 — Data jumlah penduduk
data_penduduk <- read_excel(
  "Dataset/Jumlah Penduduk Menurut Kabupaten_Kota di Jawa Tengah, 2023 (1).xlsx",
  skip = 3,
  col_names = c("kode_nama", "jumlah_penduduk")
)

# Bagian 1.3 — Data fasilitas kesehatan
data_faskes <- read_excel(
  "Dataset/Jumlah Faskes di Jawa Tengah.xlsx",
  skip = 4,
  col_names = c("kab_kota", "rs_umum", "rs_khusus", "puskesmas_inap",
                "puskesmas_non_inap", "klinik_pratama", "posyandu")
)
```

Path di atas relatif terhadap folder utama repositori, jadi pastikan working directory berada di sana. Di RStudio: *Session → Set Working Directory → Choose Directory…*, lalu pilih folder `PROJECT-VISUALISASI-DATA`. Atau jalankan `setwd("path/ke/PROJECT-VISUALISASI-DATA")` di Console. (Jika memilih *To Source File Location*, working directory akan berada di `Sintaks R/`, sehingga path harus diawali `../Dataset/`.)

### 4. Jalankan skrip

Buka `Sintaks R/PROJECT VISUALISASI DATA.R` di RStudio, lalu jalankan seluruhnya (`Ctrl + Shift + Enter`) atau per bagian (`Ctrl + Enter`) mengikuti urutan nomor bagian. Hasilnya:

- Grafik tampil pada panel *Plots*.
- Statistik deskriptif, hasil uji Spearman, peringkat rasio, dan koefisien variasi tampil pada *Console*.

### Catatan

- Perintah `View()` pada bagian 1.4–1.5 hanya berfungsi di RStudio.
- Pencocokan data penduduk dan fasilitas dilakukan lewat nama kabupaten/kota (`kab_kota`). Jika `anti_join()` pada bagian 2.3 menampilkan baris, berarti ada nama wilayah yang tidak cocok dan perlu diseragamkan terlebih dahulu.

---

## Sumber Data

BPS Provinsi Jawa Tengah (2023):

- Jumlah Fasilitas Kesehatan Menurut Jenis Fasilitas Kesehatan dan Kabupaten/Kota di Provinsi Jawa Tengah, 2023
- Jumlah Penduduk Menurut Kabupaten/Kota di Jawa Tengah, 2023
