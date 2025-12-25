-- Churn by contract type
SELECT
    contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY contract;

-- Churn by internet service
SELECT
    internet_service,
    ROUND(
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY internet_service;

-- Average tenure of churned vs retained customers
SELECT
    churn,
    ROUND(AVG(tenure), 1) AS avg_tenure
FROM customer_churn
GROUP BY churn;
