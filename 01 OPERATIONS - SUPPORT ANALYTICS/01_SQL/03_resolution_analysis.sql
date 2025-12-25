-- Average resolution time by priority
SELECT
    priority,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time
FROM support_tickets
GROUP BY priority
ORDER BY avg_resolution_time DESC;

-- Resolution distribution
SELECT
    status,
    COUNT(*) AS ticket_count
FROM support_tickets
GROUP BY status;
