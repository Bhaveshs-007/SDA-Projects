-- Create database for churn analysis
CREATE DATABASE IF NOT EXISTS churn_analysis;
USE churn_analysis;

-- Create customer churn table
CREATE TABLE customer_churn (
    customer_id VARCHAR(50),
    gender VARCHAR(10),
    senior_citizen INT,
    partner VARCHAR(5),
    dependents VARCHAR(5),
    tenure INT,
    phone_service VARCHAR(5),
    internet_service VARCHAR(50),
    contract VARCHAR(50),
    payment_method VARCHAR(50),
    monthly_charges DECIMAL(10,2),
    total_charges DECIMAL(10,2),
    churn VARCHAR(5)
);
