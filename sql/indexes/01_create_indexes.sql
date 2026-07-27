-- =====================================================
-- Performance Tuning: Indexes
-- Description: Add indexes to improve query performance
-- Author: Basma Ibrahim
-- Date: 2026-07-28
-- =====================================================

-- =====================================================
-- 1. Users Table Indexes
-- =====================================================

-- Index on email (for fast login)
CREATE INDEX idx_users_email ON users(email);

-- Index on subscription_type (for filtering)
CREATE INDEX idx_users_subscription_type ON users(subscription_type);

-- Index on is_active (for active users queries)
CREATE INDEX idx_users_is_active ON users(is_active);

-- Composite index on subscription_type and is_active (for common queries)
CREATE INDEX idx_users_subscription_active ON users(subscription_type, is_active);

-- =====================================================
-- 2. Workouts Table Indexes
-- =====================================================

-- Index on user_id (for JOINs)
CREATE INDEX idx_workouts_user_id ON workouts(user_id);

-- Index on workout_date (for date filtering)
CREATE INDEX idx_workouts_workout_date ON workouts(workout_date);

-- Index on activity_type (for grouping)
CREATE INDEX idx_workouts_activity_type ON workouts(activity_type);

-- Composite index on user_id and workout_date (for user history queries)
CREATE INDEX idx_workouts_user_date ON workouts(user_id, workout_date);

-- Composite index on activity_type and workout_date (for trend analysis)
CREATE INDEX idx_workouts_activity_date ON workouts(activity_type, workout_date);

-- =====================================================
-- 3. Incidents Table Indexes
-- =====================================================

-- Index on user_id (for JOINs)
CREATE INDEX idx_incidents_user_id ON incidents(user_id);

-- Index on reported_at (for date filtering)
CREATE INDEX idx_incidents_reported_at ON incidents(reported_at);

-- Index on status and severity (for support queries)
CREATE INDEX idx_incidents_status_severity ON incidents(status, severity);

-- Index on assigned_to (for team workload analysis)
CREATE INDEX idx_incidents_assigned_to ON incidents(assigned_to);

-- Composite index on reported_at and status (for open incidents report)
CREATE INDEX idx_incidents_date_status ON incidents(reported_at, status);

-- =====================================================
-- 4. Devices Table Indexes
-- =====================================================

-- Index on user_id (for JOINs)
CREATE INDEX idx_devices_user_id ON devices(user_id);

-- Index on device_type (for filtering)
CREATE INDEX idx_devices_device_type ON devices(device_type);

-- Index on app_version (for version analysis)
CREATE INDEX idx_devices_app_version ON devices(app_version);

-- Composite index on user_id and is_active (for active devices)
CREATE INDEX idx_devices_user_active ON devices(user_id, is_active);

-- =====================================================
-- 5. Payments Table Indexes
-- =====================================================

-- Index on user_id (for JOINs)
CREATE INDEX idx_payments_user_id ON payments(user_id);

-- Index on payment_date (for revenue reports)
CREATE INDEX idx_payments_payment_date ON payments(payment_date);

-- Index on payment_status (for filtering)
CREATE INDEX idx_payments_status ON payments(payment_status);

-- Index on transaction_id (for quick lookup)
CREATE INDEX idx_payments_transaction_id ON payments(transaction_id);

-- Composite index on user_id and payment_date (for user spending history)
CREATE INDEX idx_payments_user_date ON payments(user_id, payment_date);

-- =====================================================
-- 6. Subscriptions Table Indexes
-- =====================================================

-- Index on user_id (for JOINs)
CREATE INDEX idx_subscriptions_user_id ON subscriptions(user_id);

-- Index on end_date (for expiry tracking)
CREATE INDEX idx_subscriptions_end_date ON subscriptions(end_date);

-- Index on is_active and end_date (for active subscriptions report)
CREATE INDEX idx_subscriptions_active_end ON subscriptions(is_active, end_date);

-- Index on plan_type (for subscription distribution)
CREATE INDEX idx_subscriptions_plan_type ON subscriptions(plan_type);

-- =====================================================
-- 7. Audit Log Table Indexes
-- =====================================================

-- Index on table_name and record_id (for tracking specific records)
CREATE INDEX idx_audit_log_table_record ON audit_log(table_name, record_id);

-- Index on changed_at (for date range queries)
CREATE INDEX idx_audit_log_changed_at ON audit_log(changed_at);

-- Index on operation (for filtering)
CREATE INDEX idx_audit_log_operation ON audit_log(operation);

-- =====================================================
-- 8. Device Logs Table Indexes
-- =====================================================

-- Index on user_id (for JOINs)
CREATE INDEX idx_device_logs_user_id ON device_logs(user_id);

-- Index on log_time (for date filtering)
CREATE INDEX idx_device_logs_log_time ON device_logs(log_time);

-- Index on log_type (for filtering)
CREATE INDEX idx_device_logs_log_type ON device_logs(log_type);

-- Composite index on user_id and log_time (for user activity timeline)
CREATE INDEX idx_device_logs_user_time ON device_logs(user_id, log_time);