-- =====================================================
-- Stored Procedure: Get_Subscription_Report
-- Description: Subscription analytics and revenue report
-- Author: Basma Ibrahim
-- Date: 2026-07-27
-- =====================================================

DELIMITER //

CREATE PROCEDURE Get_Subscription_Report(
    IN p_report_date DATE
)
BEGIN
    -- 1. Subscription distribution
    SELECT 
        subscription_type,
        COUNT(*) AS user_count,
        ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM users WHERE is_active = TRUE), 2) AS percentage
    FROM users
    WHERE is_active = TRUE
    GROUP BY subscription_type
    ORDER BY user_count DESC;
    
    -- 2. Active subscriptions (with expiry)
    SELECT 
        s.plan_type,
        COUNT(*) AS active_subscriptions,
        ROUND(AVG(s.price), 2) AS avg_price,
        ROUND(SUM(s.price), 2) AS total_revenue,
        COUNT(CASE WHEN s.auto_renew = TRUE THEN 1 END) AS auto_renew_count
    FROM subscriptions s
    JOIN users u ON s.user_id = u.user_id
    WHERE s.is_active = TRUE
        AND s.end_date >= p_report_date
        AND u.is_active = TRUE
    GROUP BY s.plan_type
    ORDER BY active_subscriptions DESC;
    
    -- 3. Subscriptions expiring soon (next 30 days)
    SELECT 
        u.user_id,
        u.first_name,
        u.last_name,
        u.email,
        s.plan_type,
        s.end_date,
        DATEDIFF(s.end_date, p_report_date) AS days_until_expiry
    FROM subscriptions s
    JOIN users u ON s.user_id = u.user_id
    WHERE s.is_active = TRUE
        AND s.end_date BETWEEN p_report_date AND DATE_ADD(p_report_date, INTERVAL 30 DAY)
        AND u.is_active = TRUE
    ORDER BY s.end_date ASC
    LIMIT 20;
    
    -- 4. Revenue by month (last 6 months)
    SELECT 
        DATE_FORMAT(payment_date, '%Y-%m') AS month,
        COUNT(*) AS payment_count,
        COUNT(DISTINCT user_id) AS unique_users,
        ROUND(SUM(amount), 2) AS total_revenue,
        ROUND(AVG(amount), 2) AS avg_payment
    FROM payments
    WHERE payment_status = 'Completed'
        AND payment_date >= DATE_SUB(p_report_date, INTERVAL 6 MONTH)
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
    ORDER BY month DESC;
    
    -- 5. Lifetime value by subscription type
    SELECT 
        u.subscription_type,
        COUNT(DISTINCT u.user_id) AS users,
        ROUND(SUM(p.amount), 2) AS total_lifetime_value,
        ROUND(AVG(p.amount), 2) AS avg_lifetime_value
    FROM users u
    JOIN payments p ON u.user_id = p.user_id
    WHERE p.payment_status = 'Completed'
        AND u.is_active = TRUE
    GROUP BY u.subscription_type
    ORDER BY total_lifetime_value DESC;
    
END //

DELIMITER ;
-- تقرير الاشتراكات بتاريخ النهاردة
CALL Get_Subscription_Report(CURDATE());

-- تقرير الاشتراكات بتاريخ معين
CALL Get_Subscription_Report('2026-07-27');