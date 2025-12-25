-- Sales by category
SELECT
    category,
    ROUND(SUM(sales), 2) AS category_sales,
    ROUND(SUM(profit), 2) AS category_profit
FROM sales
GROUP BY category
ORDER BY category_sales DESC;

-- Regional performance ranking
SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

-- Top 10 profitable products
SELECT
    product_name,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;
