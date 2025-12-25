-- Monthly sales trend
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    ROUND(SUM(sales), 2) AS monthly_sales
FROM sales
GROUP BY month
ORDER BY month;

-- Year-over-Year sales comparison
SELECT
    YEAR(order_date) AS year,
    ROUND(SUM(sales), 2) AS yearly_sales
FROM sales
GROUP BY year
ORDER BY year;

