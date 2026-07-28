-- Archieve Tables
CREATE TABLE IF NOT EXISTS workouts_archive LIKE workouts;
CREATE TABLE IF NOT EXISTS device_logs_archive LIKE device_logs;
CREATE TABLE IF NOT EXISTS payments_archive LIKE payments;
CREATE TABLE IF NOT EXISTS audit_log_archive LIKE audit_log;
CREATE TABLE IF NOT EXISTS archive_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    archive_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    archived_before_date DATE,
    tables_archived VARCHAR(255),
    records_archived INT,
    archived_by VARCHAR(100)
);