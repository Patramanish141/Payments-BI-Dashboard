-- ============================================================
-- Payments BI Dashboard — Core SQL Queries
-- Database: data/upi_transactions.db (table: transactions)
-- ============================================================

-- 1. Monthly transaction volume & value trend
SELECT
    month,
    COUNT(*) AS total_transactions,
    SUM(amount_inr) AS total_value_inr,
    ROUND(AVG(amount_inr), 2) AS avg_ticket_size
FROM transactions
GROUP BY month
ORDER BY month;


-- 2. Overall success vs failure rate
SELECT
    transaction_status,
    COUNT(*) AS count,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM transactions), 2) AS pct_of_total
FROM transactions
GROUP BY transaction_status;


-- 3. Success rate by bank (sender side) — which banks have quality issues?
SELECT
    sender_bank,
    COUNT(*) AS total_txns,
    SUM(CASE WHEN transaction_status = 'SUCCESS' THEN 1 ELSE 0 END) AS successful_txns,
    ROUND(100.0 * SUM(CASE WHEN transaction_status = 'SUCCESS' THEN 1 ELSE 0 END) / COUNT(*), 2) AS success_rate_pct
FROM transactions
GROUP BY sender_bank
ORDER BY success_rate_pct ASC;


-- 4. Bank-wise market share (by transaction volume)
SELECT
    sender_bank,
    COUNT(*) AS total_txns,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM transactions), 2) AS market_share_pct,
    SUM(amount_inr) AS total_value_inr
FROM transactions
GROUP BY sender_bank
ORDER BY total_txns DESC;


-- 5. State-wise transaction distribution
SELECT
    sender_state,
    COUNT(*) AS total_txns,
    SUM(amount_inr) AS total_value_inr,
    ROUND(AVG(amount_inr), 2) AS avg_ticket_size
FROM transactions
GROUP BY sender_state
ORDER BY total_txns DESC;


-- 6. Transaction type mix (P2P vs P2M vs Bill Payment vs Recharge)
SELECT
    transaction_type,
    COUNT(*) AS total_txns,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM transactions), 2) AS pct_of_total,
    SUM(amount_inr) AS total_value_inr
FROM transactions
GROUP BY transaction_type
ORDER BY total_txns DESC;


-- 7. Merchant category breakdown (for P2M transactions)
SELECT
    merchant_category,
    COUNT(*) AS total_txns,
    SUM(amount_inr) AS total_value_inr,
    ROUND(AVG(amount_inr), 2) AS avg_ticket_size
FROM transactions
WHERE transaction_type = 'P2M'
GROUP BY merchant_category
ORDER BY total_value_inr DESC;


-- 8. Peak transaction hours (hour-of-day pattern)
SELECT
    hour_of_day,
    COUNT(*) AS total_txns,
    ROUND(AVG(amount_inr), 2) AS avg_ticket_size
FROM transactions
GROUP BY hour_of_day
ORDER BY hour_of_day;


-- 9. Weekday vs weekend comparison
SELECT
    CASE WHEN is_weekend = 1 THEN 'Weekend' ELSE 'Weekday' END AS day_type,
    COUNT(*) AS total_txns,
    ROUND(AVG(amount_inr), 2) AS avg_ticket_size,
    ROUND(100.0 * SUM(CASE WHEN transaction_status = 'SUCCESS' THEN 1 ELSE 0 END) / COUNT(*), 2) AS success_rate_pct
FROM transactions
GROUP BY day_type;


-- 10. Fraud rate by merchant category
SELECT
    merchant_category,
    COUNT(*) AS total_txns,
    SUM(fraud_flag) AS flagged_fraud_txns,
    ROUND(100.0 * SUM(fraud_flag) / COUNT(*), 3) AS fraud_rate_pct
FROM transactions
GROUP BY merchant_category
ORDER BY fraud_rate_pct DESC;


-- 11. Fraud rate by device type & network type
SELECT
    device_type,
    network_type,
    COUNT(*) AS total_txns,
    SUM(fraud_flag) AS flagged_fraud_txns,
    ROUND(100.0 * SUM(fraud_flag) / COUNT(*), 3) AS fraud_rate_pct
FROM transactions
GROUP BY device_type, network_type
ORDER BY fraud_rate_pct DESC;


-- 12. Age-group spending behavior (sender side)
SELECT
    sender_age_group,
    COUNT(*) AS total_txns,
    ROUND(AVG(amount_inr), 2) AS avg_ticket_size,
    SUM(amount_inr) AS total_value_inr
FROM transactions
GROUP BY sender_age_group
ORDER BY sender_age_group;
