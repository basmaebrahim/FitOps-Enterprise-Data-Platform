CREATE OR REPLACE VIEW vw_UserWorkoutAnalytics AS
SELECT 
    u.user_id,
    u.first_name,
    u.last_name,
    u.subscription_type,
    w.activity_type,
    COUNT(w.workout_id) AS total_workouts,
    ROUND(AVG(w.duration_mins), 2) AS avg_duration,
    ROUND(AVG(w.calories_burned), 2) AS avg_calories,
    ROUND(SUM(w.distance_km), 2) AS total_distance,
    MAX(w.workout_date) AS last_workout_date,
    ROUND(AVG(w.heart_rate_avg), 2) AS avg_heart_rate
FROM users u
JOIN workouts w ON u.user_id = w.user_id
GROUP BY u.user_id, w.activity_type;

-- المستخدمين اللي بيلعبوا Running وبيسجلوا أعلى سعرات
SELECT * FROM vw_UserWorkoutAnalytics 
WHERE activity_type = 'Running'
ORDER BY avg_calories DESC 
LIMIT 10;