-- =====================================================
-- Trigger: Validate User Email
-- Description: Ensure email is valid before insert
-- Author: Basma Ibrahim
-- Date: 2026-07-27
-- =====================================================

DROP TRIGGER IF EXISTS validate_user_email;

DELIMITER //

CREATE TRIGGER validate_user_email
BEFORE INSERT ON users
FOR EACH ROW
BEGIN
    -- Check if email contains @ and .
    IF NEW.email NOT LIKE '%@%' OR NEW.email NOT LIKE '%.%' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid email format! Email must contain @ and .';
    END IF;
END //

DELIMITER ;
-- 1. محاولة إدخال إيميل من غير @ (هتفشل)
INSERT INTO users (first_name, last_name, email, password_hash) 
VALUES ('Invalid', 'Email', 'invalidemail.com', 'hashed');
-- ❌ Error: Invalid email format!

-- 2. محاولة إدخال إيميل منغير . (هتفشل)
INSERT INTO users (first_name, last_name, email, password_hash) 
VALUES ('Invalid', 'Email', 'invalid@emailcom', 'hashed');
-- ❌ Error: Invalid email format!

-- 3. إدخال إيميل صحيح (هينجح)
INSERT INTO users (first_name, last_name, email, password_hash) 
VALUES ('Valid', 'Email', 'valid@email.com', 'hashed');
-- ✅ Success!