-- Conversion by traffic source
SELECT
    u.source,
    COUNT(DISTINCT h.user_id) AS visitors,
    COUNT(DISTINCT pc.user_id) AS purchasers,
    ROUND(
        COUNT(DISTINCT pc.user_id) * 100.0 /
        COUNT(DISTINCT h.user_id),
        2
    ) AS conversion_rate
FROM users u
LEFT JOIN home_page h ON u.user_id = h.user_id
LEFT JOIN payment_confirmation pc ON u.user_id = pc.user_id
GROUP BY u.source
ORDER BY conversion_rate DESC;
