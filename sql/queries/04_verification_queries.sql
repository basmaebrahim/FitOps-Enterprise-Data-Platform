-- كم عدد المستخدمين؟
SELECT COUNT(*) AS total_users FROM users;

-- كم عدد التمارين؟
SELECT COUNT(*) AS total_workouts FROM workouts;

-- توزيع الاشتراكات
SELECT subscription_type, COUNT(*) FROM users GROUP BY subscription_type;

-- أعلى 5 مستخدمين في عدد التمارين
SELECT 
    u.first_name,
    u.last_name,
    COUNT(w.workout_id) AS workouts_count
FROM users u
JOIN workouts w ON u.user_id = w.user_id
GROUP BY u.user_id
ORDER BY workouts_count DESC
LIMIT 5;