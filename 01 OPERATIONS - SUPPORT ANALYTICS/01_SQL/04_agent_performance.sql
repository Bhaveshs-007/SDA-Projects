-- Tickets handled by agent
SELECT
    assigned_to AS agent,
    COUNT(ticket_id) AS tickets_handled,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time
FROM support_tickets
GROUP BY assigned_to
ORDER BY tickets_handled DESC;

-- SLA breach count by agent
SELECT
    assigned_to AS agent,
    COUNT(*) AS sla_breaches
FROM support_tickets
WHERE resolution_time_hours > sla_hours
GROUP BY assigned_to
ORDER BY sla_breaches DESC;
