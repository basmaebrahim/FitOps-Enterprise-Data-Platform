CREATE OR REPLACE VIEW vw_SubscriptionMetrics AS
SELECT 
    s.plan_type,
    COUNT(s.subscription_id) AS total_subscriptions,
    COUNT(DISTINCT s.user_id) AS unique_users,
    ROUND(AVG(s.price), 2) AS avg_price,
    ROUND(SUM(s.price), 2) AS total_monthly_revenue,
    COUNT(CASE WHEN s.auto_renew = TRUE THEN 1 END) AS auto_renew_count,
    COUNT(CASE WHEN s.end_date < CURDATE() THEN 1 END) AS expired_count,
    COUNT(CASE WHEN s.end_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY) THEN 1 END) AS expiring_soon
FROM subscriptions s
WHERE s.is_active = TRUE
GROUP BY s.plan_type;

-- كل الـ Metrics
SELECT * FROM vw_SubscriptionMetrics;