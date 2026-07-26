-- =====================================================
-- FitOps Enterprise Data Platform
-- Schema: All Tables (Batch Creation)
-- Author: Basma Ibrahim
-- Date: 2026-07-27
-- =====================================================

-- =====================================================
-- 1. User Profiles Table
-- =====================================================
USE fitops_db;
DROP TABLE IF EXISTS user_profiles;

CREATE TABLE user_profiles (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    bio TEXT,
    profile_pic_url VARCHAR(255),
    fitness_goal ENUM('Lose Weight', 'Build Muscle', 'Stay Fit', 'Marathon', 'Other') DEFAULT 'Stay Fit',
    fitness_level ENUM('Beginner', 'Intermediate', 'Advanced', 'Expert') DEFAULT 'Beginner',
    height_cm DECIMAL(5,2),
    weight_kg DECIMAL(5,2),
    preferred_workout_time ENUM('Morning', 'Afternoon', 'Evening', 'Night') DEFAULT 'Morning',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE INDEX idx_user_profiles_user_id ON user_profiles(user_id);
CREATE INDEX idx_user_profiles_fitness_level ON user_profiles(fitness_level);

-- =====================================================
-- 2. Devices Table
-- =====================================================
DROP TABLE IF EXISTS devices;

CREATE TABLE devices (
    device_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    device_name VARCHAR(100) NOT NULL,
    device_type ENUM('iOS', 'Android', 'Web', 'SmartWatch') NOT NULL,
    device_model VARCHAR(100),
    os_version VARCHAR(50),
    app_version VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_seen DATETIME DEFAULT CURRENT_TIMESTAMP,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE INDEX idx_devices_user_id ON devices(user_id);
CREATE INDEX idx_devices_device_type ON devices(device_type);
CREATE INDEX idx_devices_app_version ON devices(app_version);

-- =====================================================
-- 3. Device Logs Table
-- =====================================================
DROP TABLE IF EXISTS device_logs;

CREATE TABLE device_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    device_id INT NOT NULL,
    user_id INT NOT NULL,
    log_type ENUM('Login', 'Logout', 'Session Start', 'Session End', 'App Crash', 'Sync') NOT NULL,
    log_details TEXT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    log_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (device_id) REFERENCES devices(device_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE INDEX idx_device_logs_device_id ON device_logs(device_id);
CREATE INDEX idx_device_logs_user_id ON device_logs(user_id);
CREATE INDEX idx_device_logs_log_time ON device_logs(log_time);

-- =====================================================
-- 4. Incidents Table
-- =====================================================
DROP TABLE IF EXISTS incidents;

CREATE TABLE incidents (
    incident_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    device_id INT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    issue_type ENUM('App Crash', 'Sync Error', 'Login Issue', 'Payment Failed', 'Data Loss', 'Performance Issue', 'Other') NOT NULL,
    severity ENUM('Critical', 'High', 'Medium', 'Low') DEFAULT 'Medium',
    status ENUM('New', 'Open', 'In Progress', 'Resolved', 'Closed') DEFAULT 'New',
    reported_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    resolved_at DATETIME,
    assigned_to VARCHAR(100),
    resolution_notes TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (device_id) REFERENCES devices(device_id) ON DELETE SET NULL
);

CREATE INDEX idx_incidents_user_id ON incidents(user_id);
CREATE INDEX idx_incidents_device_id ON incidents(device_id);
CREATE INDEX idx_incidents_status ON incidents(status);
CREATE INDEX idx_incidents_severity ON incidents(severity);
CREATE INDEX idx_incidents_reported_at ON incidents(reported_at);

-- =====================================================
-- 5. Incident History Table
-- =====================================================
DROP TABLE IF EXISTS incident_history;

CREATE TABLE incident_history (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    incident_id INT NOT NULL,
    old_status ENUM('New', 'Open', 'In Progress', 'Resolved', 'Closed'),
    new_status ENUM('New', 'Open', 'In Progress', 'Resolved', 'Closed') NOT NULL,
    notes TEXT,
    changed_by VARCHAR(100),
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (incident_id) REFERENCES incidents(incident_id) ON DELETE CASCADE
);

CREATE INDEX idx_incident_history_incident_id ON incident_history(incident_id);

-- =====================================================
-- 6. Subscriptions Table
-- =====================================================
DROP TABLE IF EXISTS subscriptions;

CREATE TABLE subscriptions (
    subscription_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    plan_type ENUM('Free', 'Premium Monthly', 'Premium Yearly', 'Pro Monthly', 'Pro Yearly') NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    currency ENUM('USD', 'EUR', 'EGP') DEFAULT 'USD',
    start_date DATE NOT NULL,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    auto_renew BOOLEAN DEFAULT FALSE,
    payment_method ENUM('Credit Card', 'PayPal', 'Apple Pay', 'Google Pay', 'Bank Transfer') DEFAULT 'Credit Card',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE INDEX idx_subscriptions_user_id ON subscriptions(user_id);
CREATE INDEX idx_subscriptions_plan_type ON subscriptions(plan_type);
CREATE INDEX idx_subscriptions_is_active ON subscriptions(is_active);
CREATE INDEX idx_subscriptions_end_date ON subscriptions(end_date);

-- =====================================================
-- 7. Payments Table
-- =====================================================
DROP TABLE IF EXISTS payments;

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    subscription_id INT,
    amount DECIMAL(10,2) NOT NULL,
    currency ENUM('USD', 'EUR', 'EGP') DEFAULT 'USD',
    payment_method ENUM('Credit Card', 'PayPal', 'Apple Pay', 'Google Pay', 'Bank Transfer') NOT NULL,
    transaction_id VARCHAR(100) UNIQUE,
    payment_status ENUM('Pending', 'Completed', 'Failed', 'Refunded') DEFAULT 'Pending',
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (subscription_id) REFERENCES subscriptions(subscription_id) ON DELETE SET NULL
);

CREATE INDEX idx_payments_user_id ON payments(user_id);
CREATE INDEX idx_payments_subscription_id ON payments(subscription_id);
CREATE INDEX idx_payments_transaction_id ON payments(transaction_id);
CREATE INDEX idx_payments_payment_status ON payments(payment_status);

-- =====================================================
-- 8. Invoices Table
-- =====================================================
DROP TABLE IF EXISTS invoices;

CREATE TABLE invoices (
    invoice_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    payment_id INT,
    invoice_number VARCHAR(50) UNIQUE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    currency ENUM('USD', 'EUR', 'EGP') DEFAULT 'USD',
    issue_date DATE NOT NULL,
    due_date DATE,
    status ENUM('Paid', 'Unpaid', 'Overdue', 'Cancelled') DEFAULT 'Unpaid',
    pdf_url VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (payment_id) REFERENCES payments(payment_id) ON DELETE SET NULL
);

CREATE INDEX idx_invoices_user_id ON invoices(user_id);
CREATE INDEX idx_invoices_payment_id ON invoices(payment_id);
CREATE INDEX idx_invoices_invoice_number ON invoices(invoice_number);
CREATE INDEX idx_invoices_status ON invoices(status);

-- =====================================================
-- 9. Audit Log Table
-- =====================================================
DROP TABLE IF EXISTS audit_log;

CREATE TABLE audit_log (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    operation ENUM('INSERT', 'UPDATE', 'DELETE') NOT NULL,
    old_data JSON,
    new_data JSON,
    changed_by VARCHAR(100) NOT NULL,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);
CREATE INDEX idx_audit_log_record_id ON audit_log(record_id);
CREATE INDEX idx_audit_log_changed_at ON audit_log(changed_at);

-- =====================================================
-- 10. Error Log Table
-- =====================================================
DROP TABLE IF EXISTS error_log;

CREATE TABLE error_log (
    error_id INT AUTO_INCREMENT PRIMARY KEY,
    error_code INT,
    error_message TEXT NOT NULL,
    error_stack TEXT,
    module VARCHAR(100),
    severity ENUM('Info', 'Warning', 'Error', 'Critical') DEFAULT 'Error',
    user_id INT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    logged_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    resolved BOOLEAN DEFAULT FALSE,
    resolution_notes TEXT,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL
);

CREATE INDEX idx_error_log_user_id ON error_log(user_id);
CREATE INDEX idx_error_log_severity ON error_log(severity);
CREATE INDEX idx_error_log_logged_at ON error_log(logged_at);