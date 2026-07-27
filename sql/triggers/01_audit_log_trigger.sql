-- =====================================================
-- Trigger: Audit Users Table
-- Description: Log all INSERT, UPDATE, DELETE operations on users table
-- Author: Basma Ibrahim
-- Date: 2026-07-27
-- =====================================================

-- 1. Drop old triggers if exist
DROP TRIGGER IF EXISTS users_after_insert;
DROP TRIGGER IF EXISTS users_after_update;
DROP TRIGGER IF EXISTS users_before_delete;
DELIMITER //
create TRIGGER user_after_insert

after insert ON users
for each row
begin insert into audit_log (table_name , record_id , operation , new_date , changed_by , ip_address )
VALUES (
        'users',
        NEW.user_id,
        'INSERT',
        JSON_OBJECT(
            'user_id', NEW.user_id,
            'first_name', NEW.first_name,
            'last_name', NEW.last_name,
            'email', NEW.email,
            'subscription_type', NEW.subscription_type
        ),
        USER(),
        '127.0.0.1'
    );
END //
delimiter // ;
-- 3. Trigger after UPDATE
DELIMITER //
create trigger users_after_update
after update on users
for each row
begin
insert into audit_log ( table_name,
        record_id,
        operation,
        old_data,
        new_data,
        changed_by,
        ip_address
    )
    VALUES (
        'users',
        NEW.user_id,
        'UPDATE',
        JSON_OBJECT(
            'first_name', OLD.first_name,
            'last_name', OLD.last_name,
            'email', OLD.email,
            'subscription_type', OLD.subscription_type,
            'is_active', OLD.is_active
        ),
        JSON_OBJECT(
            'first_name', NEW.first_name,
            'last_name', NEW.last_name,
            'email', NEW.email,
            'subscription_type', NEW.subscription_type,
            'is_active', NEW.is_active
        ),
        USER(),
        '127.0.0.1'
    );
END //

DELIMITER ;
-- 4. Trigger before DELETE
DELIMITER //

CREATE TRIGGER users_before_delete
BEFORE DELETE ON users
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (
        table_name,
        record_id,
        operation,
        old_data,
        changed_by,
        ip_address
    )
    VALUES (
        'users',
        OLD.user_id,
        'DELETE',
        JSON_OBJECT(
            'user_id', OLD.user_id,
            'first_name', OLD.first_name,
            'last_name', OLD.last_name,
            'email', OLD.email,
            'is_active', OLD.is_active
        ),
        USER(),
        '127.0.0.1'
    );
END //

DELIMITER ;
-- 1. أضف مستخدم جديد
INSERT INTO users (first_name, last_name, email, password_hash) 
VALUES ('Test', 'User', 'test@email.com', 'hashed_test');

-- 2. عدل بياناته
UPDATE users 
SET subscription_type = 'Premium' 
WHERE email = 'test@email.com';

-- 3. امسحه
DELETE FROM users WHERE email = 'test@email.com';

-- 4. شوف الـ Audit Log
SELECT * FROM audit_log 
WHERE table_name = 'users' 
ORDER BY changed_at DESC 
LIMIT 5;

