-- =====================================================
-- FitOps Enterprise Data Platform
-- Schema: Users Table
-- Description: Stores core user account information
-- Author: Basma Ibrahim
-- Date: 2026-07-26
-- =====================================================

-- Step 1: Drop table if exists (for safe re-runs)
DROP TABLE IF EXISTS users;

-- Step 2: Create users table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    gender ENUM('Male', 'Female', 'Other') DEFAULT 'Other',
    subscription_type ENUM('Free', 'Premium', 'Pro') DEFAULT 'Free',
    subscription_expiry DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login DATETIME
);

-- Step 3: Create indexes for performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_subscription_type ON users(subscription_type);
CREATE INDEX idx_users_is_active ON users(is_active);