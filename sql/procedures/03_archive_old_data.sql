-- 1. نمسح الجداول القديمة لو موجودة (عشان نبدأ من جديد)
DROP TABLE IF EXISTS workouts_archive;
DROP TABLE IF EXISTS device_logs_archive;
DROP TABLE IF EXISTS payments_archive;
DROP TABLE IF EXISTS audit_log_archive;
DROP TABLE IF EXISTS archive_log;

-- 2. نعمل الجداول الجديدة
CREATE TABLE workouts_archive LIKE workouts;
CREATE TABLE device_logs_archive LIKE device_logs;
CREATE TABLE payments_archive LIKE payments;
CREATE TABLE audit_log_archive LIKE audit_log;

-- 3. نضيف عمود archived_at في كل جدول أرشيف
ALTER TABLE workouts_archive ADD COLUMN archived_at DATETIME;
ALTER TABLE device_logs_archive ADD COLUMN archived_at DATETIME;
ALTER TABLE payments_archive ADD COLUMN archived_at DATETIME;
ALTER TABLE audit_log_archive ADD COLUMN archived_at DATETIME;

-- 4. نعمل جدول سجل الأرشفة
CREATE TABLE archive_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    archive_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    archived_before_date DATE,
    tables_archived VARCHAR(255),
    records_archived INT,
    archived_by VARCHAR(100)
);

-- 5. نتأكد من الجداول
SHOW TABLES LIKE '%archive%';