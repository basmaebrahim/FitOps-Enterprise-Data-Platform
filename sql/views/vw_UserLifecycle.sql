CREATE OR REPLACE VIEW vw_UserLifecycle AS
SELECT 
    u.user_id,
    u.first_name,
    u.last_name,
    u.email,
    u.created_at AS registration_date,
    u.last_login,
    DATEDIFF(NOW(), u.created_at) AS days_since_registration,
    DATEDIFF(NOW(), u.last_login) AS days_since_last_login,
    COUNT(w.workout_id) AS total_workouts,
    CASE 
        WHEN DATEDIFF(NOW(), u.last_login) > 30 THEN 'Churned'
        WHEN DATEDIFF(NOW(), u.last_login) > 14 THEN 'At Risk'
        WHEN DATEDIFF(NOW(), u.last_login) > 7 THEN 'Engaged'
        ELSE 'Active'
    END AS user_status,
    CASE 
        WHEN COUNT(w.workout_id) = 0 THEN 'Onboarding'
        WHEN COUNT(w.workout_id) < 10 THEN 'Casual'
        WHEN COUNT(w.workout_id) < 30 THEN 'Regular'
        ELSE 'Power User'
    END AS engagement_level
FROM users u
LEFT JOIN workouts w ON u.user_id = w.user_id
GROUP BY u.user_id;
-- المستخدمين اللي في خطر (At Risk)
SELECT * FROM vw_UserLifecycle WHERE user_status = 'At Risk';
