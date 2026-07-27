-- =====================================================
-- Trigger: Auto Update Last Login
-- Description: Automatically update last_login on user activity
-- Author: Basma Ibrahim
-- Date: 2026-07-27
-- =====================================================

DROP TRIGGER IF EXISTS auto_update_last_login;

DELIMITER //

CREATE TRIGGER auto_update_last_login
AFTER INSERT ON workouts
FOR EACH ROW
BEGIN
    UPDATE users 
    SET last_login = NOW() 
    WHERE user_id = NEW.user_id;
END //

DELIMITER ;
-- 1. نشوف آخر دخول للمستخدم 1
SELECT user_id, first_name, last_login FROM users WHERE user_id = 1;

-- 2. نضيف تمرين جديد
INSERT INTO workouts (user_id, activity_type, duration_mins, calories_burned) 
VALUES (1, 'Running', 30, 250);

-- 3. نشوف آخر دخول اتغير
SELECT user_id, first_name, last_login FROM users WHERE user_id = 1;
-- ✅ last_login هتتغير للوقت الحالي!