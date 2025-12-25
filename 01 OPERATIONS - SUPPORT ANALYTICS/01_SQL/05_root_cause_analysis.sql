-- SLA breaches by category
SELECT
    category,
    COUNT(*) AS breach_count
FROM support_tickets
WHERE resolution_time_hours > sla_hours
GROUP BY category
ORDER BY breach_count DESC;

-- Priority vs breach rate
SELECT
    priority,
    ROUND(
        SUM(CASE WHEN resolution_time_hours > sla_hours THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS breach_rate
FROM support_tickets
GROUP BY priority;
