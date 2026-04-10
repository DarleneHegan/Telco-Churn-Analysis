-- 1. Pengecekan Duplikat (Duplicate Check)
-- Memastikan kolom Customer_ID benar-benar unik dan tidak ada data ganda.
-- Hasil yang diharapkan: 0 baris (kosong).
SELECT customer_id, COUNT(*) AS total_count
FROM churn_data
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 2. Standardisasi Teks & Penanganan Nilai Kosong (Handling NULLs)
-- Mengubah nilai NULL/kosong pada kolom kondisional menjadi nilai yang informatif 
-- agar tidak error saat divisualisasikan di Power BI.

-- A. Jika kolom Offer kosong, kita ubah menjadi 'None'
UPDATE churn_data
SET offer = 'None'
WHERE offer IS NULL OR TRIM(offer) = '';

-- B. Jika pelanggan tidak Churn (Stayed/Joined), alasan churn-nya harus 'Not Applicable'
UPDATE churn_data
SET churn_reason = 'Not Applicable'
WHERE churn_label = 'No' AND (churn_reason IS NULL OR TRIM(churn_reason) = '');

-- 3. Validasi Logika Bisnis (Sanity Check)
-- Memastikan tidak ada nilai tagihan atau pendapatan yang bernilai negatif (minus).
-- Hasil yang diharapkan: 0 baris.
SELECT COUNT(*) AS invalid_financial_records
FROM churn_data
WHERE fixed_total_revenue < 0 
   OR monthly_charge < 0;

-- 4. Validasi Umur & Tenure
-- Memastikan tidak ada pelanggan dengan umur tidak wajar atau tenure negatif
-- Hasil yang diharapkan: 0 baris.
SELECT COUNT(*) AS invalid_demographics
FROM churn_data
WHERE age < 0 OR age > 120 
   OR tenure_in_months < 0;

-- 5. Standardisasi Spasi (Data Trimming)
-- Berjaga-jaga jika ada spasi berlebih pada input kategori kota (City) 
-- yang bisa menyebabkan kota yang sama dibaca berbeda oleh Power BI.
UPDATE churn_data
SET city = TRIM(city);

-- Melihat nilai di fixed_total_revenue yang masih ada nilai minusnya (point no 3)
SELECT customer_id, monthly_charge, total_charges, total_refunds, fixed_total_revenue 
FROM churn_data
WHERE fixed_total_revenue < 0 OR monthly_charge < 0;

-- Data Cleaning
BEGIN; -- Mulai mode "Latihan"

UPDATE churn_data 
SET fixed_total_revenue = 0 
WHERE fixed_total_revenue < 0;

-- Cek hasilnya dulu
SELECT * FROM churn_data WHERE fixed_total_revenue < 0;

-- JIKA HASILNYA SALAH, jalankan:
ROLLBACK; 

-- JIKA HASILNYA SUDAH BENAR, jalankan:
COMMIT; -- Baru sekarang jadi permanen