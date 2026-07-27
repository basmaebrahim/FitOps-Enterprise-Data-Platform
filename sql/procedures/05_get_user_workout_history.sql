-- =====================================================
-- Stored Procedure: Get_User_Workout_History
-- Description: User workout history with performance analysis
-- Author: Basma Ibrahim
-- Date: 2026-07-27
-- =====================================================

DELIMITER //

CREATE PROCEDURE Get_User_Workout_History(
    IN p_user_id INT,
    IN p_start_date DATE,
    IN p_end_date DATE
)
BEGIN
    -- 1. User basic info
    SELECT 
        u.user_id,
        u.first_name,
        u.last_name,
        u.email,
        u.subscription_type,
        u.is_active
    FROM users u
    WHERE u.user_id = p_user_id;
    
    -- 2. Overall workout statistics
    SELECT 
        COUNT(*) AS total_workouts,
        ROUND(SUM(calories_burned), 2) AS total_calories,
        ROUND(AVG(calories_burned), 2) AS avg_calories_per_workout,
        ROUND(AVG(duration_mins), 2) AS avg_duration_mins,
        SUM(duration_mins) AS total_duration_mins,
        ROUND(SUM(distance_km), 2) AS total_distance_km,
        ROUND(AVG(distance_km), 2) AS avg_distance_km,
        MIN(workout_date) AS first_workout,
        MAX(workout_date) AS last_workout
    FROM workouts
    WHERE user_id = p_user_id
        AND DATE(workout_date) BETWEEN p_start_date AND p_end_date;
    
    -- 3. Workout breakdown by activity type
    SELECT 
        activity_type,
        COUNT(*) AS count,
        ROUND(AVG(duration_mins), 2) AS avg_duration,
        ROUND(AVG(calories_burned), 2) AS avg_calories,
        ROUND(SUM(calories_burned), 2) AS total_calories,
        ROUND(AVG(distance_km), 2) AS avg_distance,
        ROUND(SUM(distance_km), 2) AS total_distance
    FROM workouts
    WHERE user_id = p_user_id
        AND DATE(workout_date) BETWEEN p_start_date AND p_end_date
    GROUP BY activity_type
    ORDER BY count DESC;
    
    -- 4. Recent workouts (last 10)
    SELECT 
        workout_id,
        activity_type,
        duration_mins,
        calories_burned,
        distance_km,
        heart_rate_avg,
        DATE(workout_date) AS workout_date,
        notes
    FROM workouts
    WHERE user_id = p_user_id
        AND DATE(workout_date) BETWEEN p_start_date AND p_end_date
    ORDER BY workout_date DESC
    LIMIT 10;
    
    -- 5. Weekly trend
    SELECT 
        DATE(workout_date) AS workout_day,
        COUNT(*) AS workouts_count,
        ROUND(SUM(calories_burned), 2) AS total_calories,
        ROUND(AVG(calories_burned), 2) AS avg_calories
    FROM workouts
    WHERE user_id = p_user_id
        AND DATE(workout_date) BETWEEN p_start_date AND p_end_date
    GROUP BY DATE(workout_date)
    ORDER BY workout_day DESC
    LIMIT 30;
    
    -- 6. Best performance (top 5 by calories)
    SELECT 
        workout_id,
        activity_type,
        duration_mins,
        calories_burned,
        distance_km,
        DATE(workout_date) AS workout_date
    FROM workouts
    WHERE user_id = p_user_id
        AND DATE(workout_date) BETWEEN p_start_date AND p_end_date
    ORDER BY calories_burned DESC
    LIMIT 5;
    
END //

DELIMITER ;
-- تاريخ تمارين المستخدم رقم 1 في آخر شهر
CALL Get_User_Workout_History(1, '2026-07-01', '2026-07-27');

-- تاريخ تمارين المستخدم رقم 2 في آخر 3 شهور
CALL Get_User_Workout_History(2, '2026-04-01', '2026-07-27');
