-- =====================================================
-- FitOps Enterprise Data Platform
-- Schema: Workouts Table
-- Description: Stores user workout activities
-- Author: Basma Ibrahim
-- Date: 2026-07-27
-- =====================================================

DROP TABLE IF EXISTS workouts;

CREATE TABLE workouts (
    workout_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    activity_type ENUM('Running', 'Cycling', 'Swimming', 'Yoga', 'Weightlifting') NOT NULL,
    duration_mins INT CHECK (duration_mins > 0),
    calories_burned DECIMAL(8,2) CHECK (calories_burned >= 0),
    distance_km DECIMAL(6,2),
    heart_rate_avg INT,
    workout_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE INDEX idx_workouts_user_id ON workouts(user_id);
CREATE INDEX idx_workouts_activity_type ON workouts(activity_type);
CREATE INDEX idx_workouts_date ON workouts(workout_date);