-- =====================================================
-- Stored Procedure: Get User Activity Report
-- Description: Returns complete user activity summary
-- Author: Basma Ibrahim
-- Date: 2026-07-27
-- =====================================================
DELIMITER //
CREATE PROCEDURE Get_User_Activity_Report (

IN p_user_id INT ,
IN p_start_date DATE ,
IN p_end_date DATE )
BEGIN 
  -- Get user basic info
   u.user_id,
        u.first_name,
        u.last_name,
        u.email,
        u.subscription_type,
        u.is_active, 
              COUNT(DISTINCT w.workout_id) AS total_workouts,
        ROUND(SUM(w.calories_burned), 2) AS total_calories,
        ROUND(AVG(w.duration_mins), 2) AS avg_workout_duration,
        COUNT(DISTINCT i.incident_id) AS total_incidents,
        COUNT(DISTINCT p.payment_id) AS total_payments,
        ROUND(SUM(p.amount), 2) AS total_spent
    FROM users u
     FROM users u
    LEFT JOIN workouts w ON u.user_id = w.user_id 
        AND w.workout_date BETWEEN p_start_date AND p_end_date
    LEFT JOIN incidents i ON u.user_id = i.user_id 
        AND i.reported_at BETWEEN p_start_date AND p_end_date
    LEFT JOIN payments p ON u.user_id = p.user_id 
        AND p.payment_date BETWEEN p_start_date AND p_end_date
    WHERE u.user_id = p_user_id
    GROUP BY u.user_id;
     -- Get recent workouts
    SELECT 
        workout_id,
        activity_type,
        duration_mins,
        calories_burned,
        distance_km,
        workout_date
    FROM workouts
    WHERE user_id = p_user_id
        AND workout_date BETWEEN p_start_date AND p_end_date
    ORDER BY workout_date DESC
    LIMIT 10;
    
    -- Get open incidents
    SELECT 
        incident_id,
        title,
        severity,
        status,
        reported_at
    FROM incidents
    WHERE user_id = p_user_id
        AND status NOT IN ('Resolved', 'Closed')
    ORDER BY reported_at DESC;
END //

DELIMITER ;
CALL Get_User_Activity_Report(1, '2026-07-01', '2026-07-27'); 





);