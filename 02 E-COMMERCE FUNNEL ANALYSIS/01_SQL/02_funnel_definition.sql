-- Funnel stage user counts
SELECT 'Home Page' AS stage, COUNT(DISTINCT user_id) AS users FROM home_page
UNION
SELECT 'Search Page', COUNT(DISTINCT user_id) FROM search_page
UNION
SELECT 'Payment Page', COUNT(DISTINCT user_id) FROM payment_page
UNION
SELECT 'Purchase', COUNT(DISTINCT user_id) FROM payment_confirmation;
