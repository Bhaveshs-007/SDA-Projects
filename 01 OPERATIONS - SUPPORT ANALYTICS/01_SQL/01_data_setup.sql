-- Create database
CREATE DATABASE IF NOT EXISTS support_analytics;
USE support_analytics;

-- Create support tickets table
CREATE TABLE support_tickets (
    ticket_id INT,
    created_date DATETIME,
    resolved_date DATETIME,
    priority VARCHAR(20),
    category VARCHAR(50),
    status VARCHAR(30),
    assigned_to VARCHAR(50),
    resolution_time_hours DECIMAL(10,2),
    sla_hours INT
);
