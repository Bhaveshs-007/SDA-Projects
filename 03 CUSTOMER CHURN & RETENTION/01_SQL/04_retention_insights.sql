-- High-risk customers (short tenure + high charges)
SELECT
    customer_id,
    tenure,
    monthly_charges
FROM customer_churn
WHERE churn = 'Yes'
  AND tenure < 12
  AND monthly_charges > 70
ORDER BY monthly_charges DESC;
