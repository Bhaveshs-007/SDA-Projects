-- SLA compliance flag
SELECT
    ticket_id,
    priority,
    resolution_time_hours,
    sla_hours,
    CASE
        WHEN resolution_time_hours <= sla_hours THEN 'Met'
        ELSE 'Breached'
    END AS sla_status
FROM support_tickets;

-- Overall SLA compliance rate
SELECT
    ROUND(
        SUM(CASE WHEN resolution_time_hours <= sla_hours THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS sla_compliance_percentage
FROM support_tickets;
