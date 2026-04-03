CREATE DATABASE crypto_growth;
USE crypto_growth;

CREATE TABLE crypto_data (
    user_id INT,
    activity_type VARCHAR(20),
    date DATE,
    coin VARCHAR(10),
    trade_volume_usd DOUBLE,
    fee_usd DOUBLE,
    deposit_amount_usd DOUBLE,
    campaign_name VARCHAR(50),
    signup_date DATE,
    country VARCHAR(50),
    acquisition_channel VARCHAR(50),
    device VARCHAR(20)
);

SELECT COUNT(*) FROM crypto_data;

-- Total Users
SELECT COUNT(DISTINCT user_id) AS total_users FROM crypto_data;

-- Total Revenue
SELECT SUM(fee_usd) AS total_revenue
FROM crypto_data
WHERE activity_type = 'Trade';

-- Total Trading Volume
SELECT SUM(trade_volume_usd) AS total_volume
FROM crypto_data
WHERE activity_type = 'Trade';

-- Total Deposits
SELECT SUM(deposit_amount_usd) AS total_deposits
FROM crypto_data
WHERE activity_type = 'Deposit';

-- Users by Channel
SELECT acquisition_channel, COUNT(DISTINCT user_id)
FROM crypto_data
GROUP BY acquisition_channel;

-- Revenue by Country
SELECT country, SUM(fee_usd)
FROM crypto_data
WHERE activity_type='Trade'
GROUP BY country;

-- Volume by Coin
SELECT coin, SUM(trade_volume_usd)
FROM crypto_data
WHERE activity_type='Trade'
GROUP BY coin;

-- Campaign Performance
SELECT campaign_name, COUNT(*)
FROM crypto_data
WHERE activity_type='Campaign'
GROUP BY campaign_name;

-- Monthly Revenue
SELECT MONTH(date), SUM(fee_usd)
FROM crypto_data
WHERE activity_type='Trade'
GROUP BY MONTH(date);

-- Monthly Deposits
SELECT MONTH(date), SUM(deposit_amount_usd)
FROM crypto_data
WHERE activity_type='Deposit'
GROUP BY MONTH(date);

