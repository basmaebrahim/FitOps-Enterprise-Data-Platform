CREATE OR REPLACE VIEW vw_RevenueReport AS
SELECT 
    DATE_FORMAT(payment_date, '%Y-%m') AS month,
    COUNT(payment_id) AS total_transactions,
    COUNT(DISTINCT user_id) AS unique_customers,
    ROUND(SUM(amount), 2) AS total_revenue,
    ROUND(AVG(amount), 2) AS avg_transaction_value,
    ROUND(SUM(amount) / COUNT(DISTINCT user_id), 2) AS revenue_per_customer
FROM payments
WHERE payment_status = 'Completed'
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY month DESC;
-- آخر 6 شهور
SELECT * FROM vw_RevenueReport LIMIT 6;

