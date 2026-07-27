-- =====================================================
-- Trigger: Prevent Negative Calories
-- Description: Prevent inserting workouts with invalid calories
-- Author: Basma Ibrahim
-- Date: 2026-07-27
-- =====================================================

DROP TRIGGER IF EXISTS prevent_negative_calories;

DELIMITER //

CREATE TRIGGER prevent_negative_calories
BEFORE INSERT ON workouts
FOR EACH ROW
BEGIN
    -- Prevent negative or zero calories
    IF NEW.calories_burned <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Calories burned must be greater than zero!';
    END IF;
    
    -- Prevent negative duration
    IF NEW.duration_mins <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Duration must be greater than zero!';
    END IF;
    
    -- Prevent negative distance
    IF NEW.distance_km < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Distance cannot be negative!';
    END IF;
END //

DELIMITER ;
-- 1. محاولة إدخال تمرين بـ calories سالب (هتفشل)
INSERT INTO workouts (user_id, activity_type, duration_mins, calories_burned) 
VALUES (1, 'Running', 30, -100);
-- Error: Calories burned must be greater than zero!

-- 2. محاولة إدخال تمرين بـ duration صفر (هتفشل)
INSERT INTO workouts (user_id, activity_type, duration_mins, calories_burned) 
VALUES (1, 'Running', 0, 250);
-- ❌ Error: Duration must be greater than zero!

-- 3. محاولة إدخال تمرين بـ distance سالب (هتفشل)
INSERT INTO workouts (user_id, activity_type, duration_mins, calories_burned, distance_km) 
VALUES (1, 'Running', 30, 250, -5);
-- ❌ Error: Distance cannot be negative!

-- 4. إدخال تمرين صحيح (هينجح)
INSERT INTO workouts (user_id, activity_type, duration_mins, calories_burned, distance_km) 
VALUES (1, 'Running', 30, 250, 5.2);
-- ✅ Success!
