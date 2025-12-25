-- Create database
CREATE DATABASE IF NOT EXISTS ecommerce_funnel;
USE ecommerce_funnel;

-- Home page visits
CREATE TABLE home_page (
    user_id INT,
    page_id INT,
    timestamp DATETIME
);

-- Search page visits
CREATE TABLE search_page (
    user_id INT,
    page_id INT,
    timestamp DATETIME
);

-- Payment page visits
CREATE TABLE payment_page (
    user_id INT,
    page_id INT,
    timestamp DATETIME
);

-- Payment confirmation (successful purchase)
CREATE TABLE payment_confirmation (
    user_id INT,
    page_id INT,
    timestamp DATETIME
);

-- User metadata
CREATE TABLE users (
    user_id INT,
    device VARCHAR(50),
    sex VARCHAR(10),
    age INT,
    source VARCHAR(50)
);
