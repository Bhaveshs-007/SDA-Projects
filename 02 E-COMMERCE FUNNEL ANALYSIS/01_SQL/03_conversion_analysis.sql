-- User progression through funnel
SELECT
    u.user_id,
    CASE WHEN h.user_id IS NOT NULL THEN 1 ELSE 0 END AS visited_home,
    CASE WHEN s.user_id IS NOT NULL THEN 1 ELSE 0 END AS searched,
    CASE WHEN p.user_id IS NOT NULL THEN 1 ELSE 0 END AS reached_payment,
    CASE WHEN pc.user_id IS NOT NULL THEN 1 ELSE 0 END AS purchased
FROM users u
LEFT JOIN home_page h ON u.user_id = h.user_id
LEFT JOIN search_page s ON u.user_id = s.user_id
LEFT JOIN payment_page p ON u.user_id = p.user_id
LEFT JOIN payment_confirmation pc ON u.user_id = pc.user_id;

-- Overall conversion rate (Home → Purchase)
SELECT
    ROUND(
        COUNT(DISTINCT pc.user_id) * 100.0 /
        COUNT(DISTINCT h.user_id),
        2
    ) AS conversion_rate_percentage
FROM home_page h
LEFT JOIN payment_confirmation pc
ON h.user_id = pc.user_id;
