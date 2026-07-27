-- =====================================================
-- ETL Pipeline: Run_ETL
-- Description: Extract, Transform, Load data to OLAP
-- Author: Basma Ibrahim
-- Date: 2026-07-28
-- =====================================================

DELIMITER //

CREATE PROCEDURE Run_ETL()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'ETL failed! Transaction rolled back.' AS error_message;
    END;
    
    START TRANSACTION;
    
    -- =====================================================
    -- Step 1: Extract & Transform - Dim_Date
    -- =====================================================
    TRUNCATE TABLE dim_date;
    
    INSERT INTO dim_date (
        date_key,
        full_date,
        year,
        quarter,
        month,
        month_name,
        day,
        day_of_week,
        day_name,
        is_weekend,
        is_holiday
    )
    SELECT 
        DATE_FORMAT(date_series, '%Y%m%d') AS date_key,
        date_series AS full_date,
        YEAR(date_series) AS year,
        QUARTER(date_series) AS quarter,
        MONTH(date_series) AS month,
        MONTHNAME(date_series) AS month_name,
        DAY(date_series) AS day,
        DAYOFWEEK(date_series) AS day_of_week,
        DAYNAME(date_series) AS day_name,
        CASE WHEN DAYOFWEEK(date_series) IN (1, 7) THEN TRUE ELSE FALSE END AS is_weekend,
        FALSE AS is_holiday
    FROM (
        SELECT DATE_SUB(CURDATE(), INTERVAL 365 DAY) + INTERVAL n DAY AS date_series
        FROM (
            SELECT @row := @row + 1 AS n
            FROM information_schema.tables
            CROSS JOIN (SELECT @row := -1) AS init
            LIMIT 730
        ) AS numbers
    ) AS dates
    WHERE date_series <= CURDATE();
    
    -- =====================================================
    -- Step 2: Extract & Transform - Dim_User
    -- =====================================================
    TRUNCATE TABLE dim_user;
    
    INSERT INTO dim_user (
        user_key,
        user_id,
        full_name,
        email,
        age,
        gender,
        subscription_type,
        join_date,
        is_active
    )
    SELECT 
        user_id AS user_key,
        user_id,
        CONCAT(first_name, ' ', last_name) AS full_name,
        email,
        TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age,
        gender,
        subscription_type,
        DATE(created_at) AS join_date,
        is_active
    FROM users;
    
    -- =====================================================
    -- Step 3: Extract & Transform - Dim_Device
    -- =====================================================
    TRUNCATE TABLE dim_device;
    
    INSERT INTO dim_device (
        device_key,
        device_id,
        device_name,
        device_type,
        device_model,
        os_version,
        app_version
    )
    SELECT 
        device_id AS device_key,
        device_id,
        device_name,
        device_type,
        device_model,
        os_version,
        app_version
    FROM devices;
    
    -- =====================================================
    -- Step 4: Extract & Transform - Dim_Workout
    -- =====================================================
    TRUNCATE TABLE dim_workout;
    
    INSERT INTO dim_workout (
        workout_key,
        workout_id,
        activity_type,
        duration_mins,
        calories_burned,
        distance_km
    )
    SELECT 
        workout_id AS workout_key,
        workout_id,
        activity_type,
        duration_mins,
        calories_burned,
        distance_km
    FROM workouts;
    
    -- =====================================================
    -- Step 5: Load - Fact_Workouts
    -- =====================================================
    TRUNCATE TABLE fact_workouts;
    
    INSERT INTO fact_workouts (
        workout_key,
        user_key,
        date_key,
        device_key,
        duration_mins,
        calories_burned,
        distance_km,
        heart_rate_avg,
        workout_date
    )
    SELECT 
        w.workout_id AS workout_key,
        w.user_id AS user_key,
        DATE_FORMAT(w.workout_date, '%Y%m%d') AS date_key,
        d.device_id AS device_key,
        w.duration_mins,
        w.calories_burned,
        w.distance_km,
        w.heart_rate_avg,
        w.workout_date
    FROM workouts w
    LEFT JOIN devices d ON w.user_id = d.user_id AND d.is_active = TRUE
    WHERE w.workout_date >= DATE_SUB(CURDATE(), INTERVAL 365 DAY);
    
    -- =====================================================
    -- Step 6: Load - Fact_Incidents
    -- =====================================================
    TRUNCATE TABLE fact_incidents;
    
    INSERT INTO fact_incidents (
        incident_key,
        user_key,
        date_key,
        device_key,
        incident_type,
        severity,
        status,
        resolution_days,
        reported_at,
        resolved_at
    )
    SELECT 
        i.incident_id AS incident_key,
        i.user_id AS user_key,
        DATE_FORMAT(i.reported_at, '%Y%m%d') AS date_key,
        i.device_id AS device_key,
        i.issue_type AS incident_type,
        i.severity,
        i.status,
        CASE 
            WHEN i.resolved_at IS NOT NULL AND i.reported_at IS NOT NULL 
            THEN DATEDIFF(i.resolved_at, i.reported_at)
            ELSE NULL 
        END AS resolution_days,
        i.reported_at,
        i.resolved_at
    FROM incidents i
    WHERE i.reported_at >= DATE_SUB(CURDATE(), INTERVAL 365 DAY);
    
    -- =====================================================
    -- Step 7: Load - Fact_Subscriptions
    -- =====================================================
    TRUNCATE TABLE fact_subscriptions;
    
    INSERT INTO fact_subscriptions (
        subscription_key,
        user_key,
        plan_type,
        price,
        currency,
        start_date,
        end_date,
        is_active,
        auto_renew,
        payment_method
    )
    SELECT 
        s.subscription_id AS subscription_key,
        s.user_id AS user_key,
        s.plan_type,
        s.price,
        s.currency,
        s.start_date,
        s.end_date,
        s.is_active,
        s.auto_renew,
        s.payment_method
    FROM subscriptions s
    WHERE s.start_date >= DATE_SUB(CURDATE(), INTERVAL 365 DAY);
CALL Update_Daily_Aggregates(CURDATE());
 -- =====================================================
    -- Step 9: Log ETL Run
    -- =====================================================
    INSERT INTO etl_log (
        run_date,
        status,
        records_extracted,
        records_transformed,
        records_loaded,
        run_duration
    )
    VALUES (
        NOW(),
        'Success',
        (SELECT COUNT(*) FROM workouts WHERE workout_date >= DATE_SUB(CURDATE(), INTERVAL 365 DAY)),
        (SELECT COUNT(*) FROM workouts WHERE workout_date >= DATE_SUB(CURDATE(), INTERVAL 365 DAY)),
        (SELECT COUNT(*) FROM fact_workouts),
        0
    );
    
    COMMIT;
    
    SELECT 'ETL Pipeline completed successfully!' AS success_message;
    
END //

DELIMITER ;

-- 1. تشغيل الـ ETL
CALL Run_ETL();

-- 2. نشوف عدد السجلات في الـ Data Warehouse
SELECT COUNT(*) FROM dim_date;
SELECT COUNT(*) FROM dim_user;
SELECT COUNT(*) FROM fact_workouts;
SELECT COUNT(*) FROM fact_incidents;

-- 3. نشوف آخر ETL Log
SELECT * FROM etl_log ORDER BY run_date DESC LIMIT 1;
