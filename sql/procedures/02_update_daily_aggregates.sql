-- =====================================================
-- Stored Procedure: Update_Daily_Aggregates
-- Description: Calculate and store daily statistics
-- Author: Basma Ibrahim
-- Date: 2026-07-27
-- =====================================================

DELIMITER //

CREATE PROCEDURE Update_Daily_Aggregates(
    IN p_date DATE
)
BEGIN
    -- Insert or update daily aggregates
    INSERT INTO daily_aggregates (
        agg_date,
        total_active_users,
        total_workouts,
        total_calories,
        avg_workout_duration,
        total_incidents,
        resolved_incidents,
        total_payments,
        total_revenue,
        created_at,
        updated_at
    )
    SELECT 
        p_date AS agg_date,
        -- عدد المستخدمين النشطين (اللي عملوا تمرين النهاردة)
        COUNT(DISTINCT w.user_id) AS total_active_users,
        -- عدد التمارين
        COUNT(w.workout_id) AS total_workouts,
        -- إجمالي السعرات المحروقة
        ROUND(SUM(w.calories_burned), 2) AS total_calories,
        -- متوسط مدة التمرين
        ROUND(AVG(w.duration_mins), 2) AS avg_workout_duration,
        -- عدد الشكاوى
        COUNT(DISTINCT i.incident_id) AS total_incidents,
        -- عدد الشكاوى المتحلة
        COUNT(DISTINCT CASE WHEN i.status IN ('Resolved', 'Closed') THEN i.incident_id END) AS resolved_incidents,
        -- عدد المدفوعات
        COUNT(p.payment_id) AS total_payments,
        -- إجمالي الإيرادات
        ROUND(SUM(p.amount), 2) AS total_revenue,
        NOW() AS created_at,
        NOW() AS updated_at
    FROM users u
    LEFT JOIN workouts w ON u.user_id = w.user_id 
        AND DATE(w.workout_date) = p_date
    LEFT JOIN incidents i ON u.user_id = i.user_id 
        AND DATE(i.reported_at) = p_date
    LEFT JOIN payments p ON u.user_id = p.user_id 
        AND DATE(p.payment_date) = p_date
    WHERE u.is_active = TRUE
    
    ON DUPLICATE KEY UPDATE
        total_active_users = VALUES(total_active_users),
        total_workouts = VALUES(total_workouts),
        total_calories = VALUES(total_calories),
        avg_workout_duration = VALUES(avg_workout_duration),
        total_incidents = VALUES(total_incidents),
        resolved_incidents = VALUES(resolved_incidents),
        total_payments = VALUES(total_payments),
        total_revenue = VALUES(total_revenue),
        updated_at = NOW();
    
    -- Return summary
    SELECT 
        p_date AS report_date,
        total_active_users,
        total_workouts,
        total_calories,
        avg_workout_duration,
        total_incidents,
        resolved_incidents,
        total_payments,
        total_revenue
    FROM daily_aggregates
    WHERE agg_date = p_date;
    
END //

DELIMITER ;
-- تحديث إحصائيات النهاردة
CALL Update_Daily_Aggregates(CURDATE());

-- تحديث إحصائيات يوم معين
CALL Update_Daily_Aggregates('2026-07-26');

-- تحديث إحصائيات شهر كامل (لو عملتيها كل يوم)