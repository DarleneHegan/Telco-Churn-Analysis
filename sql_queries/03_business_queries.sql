SELECT COUNT(*) as total_rows FROM churn_data;

-- Bagaimana profil kesehatan retensi pelanggan dan besaran dampak finansialnya?
SELECT 
    COUNT(customer_id) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS total_churned,
    ROUND(SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(customer_id), 2) AS churn_rate,
    SUM(CASE WHEN churn_label = 'Yes' THEN fixed_total_revenue ELSE 0 END) AS revenue_lost
FROM churn_data;

-- Apa faktor pendorong utama (*Key Drivers*) yang memicu keputusan pelanggan untuk churn?
SELECT churn_category, COUNT(customer_id) AS total_customers
FROM churn_data
WHERE churn_label = 'Yes'
GROUP BY churn_category
ORDER BY total_customers DESC;

-- Kapan periode paling kritis (*Critical Tenure*) di mana pelanggan paling rentan untuk berhenti?
SELECT 
    CASE 
        WHEN tenure_in_months <= 6 THEN '0-6 Months'
        WHEN tenure_in_months <= 12 THEN '7-12 Months'
        WHEN tenure_in_months <= 24 THEN '1-2 Years'
        ELSE '> 2 Years'
    END AS tenure_group,
    COUNT(customer_id) AS total_churn
FROM churn_data
WHERE churn_label = 'Yes'
GROUP BY tenure_group
ORDER BY total_churn DESC;

-- Bagaimana korelasi antara jenis layanan internet dengan tingkat kepuasan pelanggan?
SELECT internet_type, ROUND(AVG(satisfaction_score), 2) AS avg_satisfaction
FROM churn_data
GROUP BY internet_type
ORDER BY avg_satisfaction ASC;

-- Bagaimana pengaruh struktur kontrak terhadap stabilitas retensi pelanggan?
SELECT contract, churn_label, COUNT(customer_id) AS total
FROM churn_data
GROUP BY contract, churn_label
ORDER BY contract, total DESC;

-- Sejauh mana efektivitas program penawaran (*Offers*) dalam menekan angka churn?
SELECT offer, churn_label, COUNT(customer_id) AS total
FROM churn_data
WHERE offer != 'None'
GROUP BY offer, churn_label
ORDER BY offer;

-- Di wilayah mana churn tertinggi yang memerlukan intervensi segera?
SELECT city, latitude, longitude, COUNT(customer_id) AS total_churn
FROM churn_data
WHERE churn_label = 'Yes'
GROUP BY city, latitude, longitude
ORDER BY total_churn DESC;