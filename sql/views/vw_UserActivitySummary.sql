CREATE OR REPLACE VIEW vw_UserActivitySummary AS
SELECT 
    u.user_id,
    u.first_name,
    u.last_name,
    u.email,
    u.subscription_type,
    COUNT(DISTINCT w.workout_id) AS total_workouts,
    ROUND(SUM(w.calories_burned), 2) AS total_calories,
    ROUND(AVG(w.duration_mins), 2) AS avg_workout_duration,
    COUNT(DISTINCT i.incident_id) AS total_incidents,
    COUNT(DISTINCT p.payment_id) AS total_payments,
    ROUND(SUM(p.amount), 2) AS total_spent,
    u.is_active,
    u.last_login,
    DATEDIFF(NOW(), u.last_login) AS days_since_last_login
FROM users u
LEFT JOIN workouts w ON u.user_id = w.user_id
LEFT JOIN incidents i ON u.user_id = i.user_id
LEFT JOIN payments p ON u.user_id = p.user_id AND p.payment_status = 'Completed'
GROUP BY u.user_id;
-- أعلى 10 مستخدمين في السعرات المحروقة
SELECT * FROM vw_UserActivitySummary 
ORDER BY total_calories DESC 
LIMIT 10;