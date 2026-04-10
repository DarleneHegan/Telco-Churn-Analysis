# 📊 Telco Churn Analysis

## 📌 Ringkasan Proyek
Proyek ini bertujuan untuk menganalisis tingkat kehilangan pelanggan (**Churn Rate**) sebesar **26.5%** yang berdampak pada kerugian pendapatan (Revenue Lost) sebesar **$237 Juta**. Analisis ini mengintegrasikan pengolahan data dari Excel dan SQL ke dalam Dashboard Power BI untuk mengidentifikasi akar masalah dan memberikan rekomendasi strategis.

## 📂 Sumber Data
Dataset yang digunakan dalam proyek ini dapat diakses melalui tautan berikut: (https://www.kaggle.com/datasets/alfathterry/telco-customer-churn-11-1-3)

---

## 🛠️ Alur Kerja & Proses ETL
Proyek ini mengikuti siklus **ETL (Extract, Transform, Load)** sebagai berikut:

1.  **Extract:** Mengambil data mentah dari format CSV dan melakukan inspeksi awal menggunakan **Microsoft Excel** untuk validasi format dan tipe data.
2.  **Transform (Cleaning & Processing):**
    * **Excel:** Pembersihan data tahap awal (menghapus duplikat, menangani *missing values*, dan standarisasi teks).
    * **SQL:** Transformasi data kompleks, pembuatan tabel agregat, penghitungan KPI finansial, serta segmentasi pelanggan berdasarkan profil risiko.
3.  **Load (Visualization):** Memuat data yang telah dibersihkan ke dalam **Power BI** untuk membangun *Executive Dashboard* satu halaman (1920x1200 px) dengan pendekatan *storytelling*.

---

## 🎯 Pertanyaan Bisnis Strategis
Analisis ini dirancang untuk menjawab 7 poin utama:
1. **Profil Kesehatan:** Bagaimana profil kesehatan retensi pelanggan dan besaran dampak finansialnya?
2. **Faktor Pendorong:** Apa faktor pendorong utama (*Key Drivers*) yang memicu keputusan pelanggan untuk churn?
3. **Periode Kritis:** Kapan periode paling kritis (*Critical Tenure*) di mana pelanggan paling rentan untuk berhenti?
4. **Kualitas Layanan:** Bagaimana korelasi antara jenis layanan internet dengan tingkat kepuasan pelanggan?
5. **Struktur Kontrak:** Bagaimana pengaruh struktur kontrak terhadap stabilitas retensi pelanggan?
6. **Efektivitas Promo:** Sejauh mana efektivitas program penawaran (*Offers*) dalam menekan angka churn?
7. **Titik Merah Geografis:** Di wilayah mana churn tertinggi yang memerlukan intervensi segera?



