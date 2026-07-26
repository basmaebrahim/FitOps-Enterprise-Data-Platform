-- =====================================================
-- FitOps Enterprise Data Platform
-- Script: Mass Data Generation (100+ Users)
-- Author: Basma Ibrahim
-- Date: 2026-07-27
-- Description: Generates 100+ users and related data
-- =====================================================

-- =====================================================
-- 1. Generate 100+ Users
-- =====================================================

-- Drop old data (optional)
-- TRUNCATE TABLE workouts;
-- TRUNCATE TABLE device_logs;
-- TRUNCATE TABLE incident_history;
-- TRUNCATE TABLE incidents;
-- TRUNCATE TABLE payments;
-- TRUNCATE TABLE invoices;
-- TRUNCATE TABLE subscriptions;
-- TRUNCATE TABLE devices;
-- TRUNCATE TABLE user_profiles;
-- TRUNCATE TABLE users;

-- Insert 100 Users
INSERT INTO users (first_name, last_name, email, password_hash, phone, date_of_birth, gender, subscription_type, subscription_expiry, is_active, created_at, last_login) VALUES
('Ahmed', 'Mohamed', 'ahmed.mohamed@email.com', 'hashed_1', '01001112221', '1990-05-15', 'Male', 'Premium', '2026-12-31', TRUE, '2026-01-01 10:00:00', '2026-07-26 08:30:00'),
('Sara', 'Ali', 'sara.ali@email.com', 'hashed_2', '01002223332', '1992-08-22', 'Female', 'Pro', '2026-11-30', TRUE, '2026-01-05 11:00:00', '2026-07-25 18:15:00'),
('Mohamed', 'Hassan', 'mohamed.hassan@email.com', 'hashed_3', '01003334443', '1988-03-10', 'Male', 'Free', NULL, TRUE, '2026-01-10 09:30:00', '2026-07-24 20:00:00'),
('Noura', 'Khaled', 'noura.khaled@email.com', 'hashed_4', '01004445554', '1995-12-01', 'Female', 'Premium', '2026-10-15', TRUE, '2026-02-01 14:00:00', '2026-07-26 07:45:00'),
('Khaled', 'Youssef', 'khaled.youssef@email.com', 'hashed_5', '01005556665', '1991-07-19', 'Male', 'Free', NULL, TRUE, '2026-02-15 16:30:00', '2026-07-23 22:10:00'),
('Fatma', 'Hussein', 'fatma.hussein@email.com', 'hashed_6', '01006667776', '1989-11-25', 'Female', 'Pro', '2027-01-31', TRUE, '2026-03-01 08:00:00', '2026-07-26 12:20:00'),
('Omar', 'Ibrahim', 'omar.ibrahim@email.com', 'hashed_7', '01007778887', '1993-09-14', 'Male', 'Premium', '2026-09-30', TRUE, '2026-03-15 10:00:00', '2026-07-22 15:40:00'),
('Layla', 'Abdullah', 'layla.abdullah@email.com', 'hashed_8', '01008889998', '1996-04-07', 'Female', 'Free', NULL, TRUE, '2026-04-01 11:30:00', '2026-07-25 09:50:00'),
('Hassan', 'Ali', 'hassan.ali@email.com', 'hashed_9', '01009990009', '1987-06-30', 'Male', 'Pro', '2026-08-31', TRUE, '2026-04-15 13:00:00', '2026-07-24 16:30:00'),
('Mona', 'Sayed', 'mona.sayed@email.com', 'hashed_10', '01010001110', '1994-02-18', 'Female', 'Premium', '2026-12-31', TRUE, '2026-05-01 09:00:00', '2026-07-26 10:10:00'),
('Ahmed', 'Khaled', 'ahmed.khaled@email.com', 'hashed_11', '01011112221', '1991-01-20', 'Male', 'Free', NULL, TRUE, '2026-05-15 12:00:00', '2026-07-21 19:30:00'),
('Samira', 'Nasser', 'samira.nasser@email.com', 'hashed_12', '01012223332', '1990-07-07', 'Female', 'Pro', '2027-01-31', TRUE, '2026-06-01 14:30:00', '2026-07-26 14:20:00'),
('Yousef', 'Hussein', 'yousef.hussein@email.com', 'hashed_13', '01013334443', '1986-10-21', 'Male', 'Premium', '2026-11-30', TRUE, '2026-06-15 08:30:00', '2026-07-23 11:40:00'),
('Rania', 'Mohamed', 'rania.mohamed@email.com', 'hashed_14', '01014445554', '1993-03-25', 'Female', 'Free', NULL, TRUE, '2026-07-01 10:00:00', '2026-07-25 17:50:00'),
('Tamer', 'Ali', 'tamer.ali@email.com', 'hashed_15', '01015556665', '1989-12-31', 'Male', 'Pro', '2026-10-31', TRUE, '2026-07-15 15:00:00', '2026-07-26 09:00:00');

-- Insert 85 More Users with Random Names (Total: 100+)
INSERT INTO users (first_name, last_name, email, password_hash, phone, date_of_birth, gender, subscription_type, subscription_expiry, is_active, created_at, last_login) VALUES
('Hana', 'Ibrahim', 'hana.ibrahim@email.com', 'hashed_16', '01016667776', '1995-09-12', 'Female', 'Premium', '2027-02-28', TRUE, '2026-01-20 08:00:00', '2026-07-20 13:20:00'),
('Kareem', 'Sayed', 'kareem.sayed@email.com', 'hashed_17', '01017778887', '1992-04-05', 'Male', 'Free', NULL, TRUE, '2026-02-10 09:30:00', '2026-07-19 21:15:00'),
('Dina', 'Mahmoud', 'dina.mahmoud@email.com', 'hashed_18', '01018889998', '1988-11-28', 'Female', 'Pro', '2026-12-31', TRUE, '2026-03-05 12:00:00', '2026-07-26 11:30:00'),
('Sami', 'Youssef', 'sami.youssef@email.com', 'hashed_19', '01019990009', '1994-07-15', 'Male', 'Premium', '2027-03-31', TRUE, '2026-03-20 14:30:00', '2026-07-24 20:45:00'),
('Lina', 'Hassan', 'lina.hassan@email.com', 'hashed_20', '01020001110', '1991-10-03', 'Female', 'Free', NULL, TRUE, '2026-04-10 10:00:00', '2026-07-22 16:10:00'),
('Hesham', 'Osman', 'hesham.osman@email.com', 'hashed_21', '01021112221', '1987-06-22', 'Male', 'Pro', '2026-09-30', TRUE, '2026-04-25 11:00:00', '2026-07-25 14:35:00'),
('Nadia', 'Ahmed', 'nadia.ahmed@email.com', 'hashed_22', '01022223332', '1996-03-11', 'Female', 'Premium', '2027-01-31', TRUE, '2026-05-10 15:00:00', '2026-07-26 08:50:00'),
('Amr', 'Khaled', 'amr.khaled@email.com', 'hashed_23', '01023334443', '1989-08-09', 'Male', 'Free', NULL, TRUE, '2026-05-25 09:30:00', '2026-07-23 19:05:00'),
('Salma', 'Sherif', 'salma.sherif@email.com', 'hashed_24', '01024445554', '1993-12-27', 'Female', 'Pro', '2026-11-30', TRUE, '2026-06-10 10:30:00', '2026-07-26 15:15:00'),
('Yasser', 'Nasser', 'yasser.nasser@email.com', 'hashed_25', '01025556665', '1986-05-18', 'Male', 'Premium', '2027-02-28', TRUE, '2026-06-20 12:00:00', '2026-07-21 12:00:00');

-- Continue generating random users (total: 100+)
INSERT INTO users (first_name, last_name, email, password_hash, phone, date_of_birth, gender, subscription_type, subscription_expiry, is_active, created_at, last_login) VALUES
('Hala', 'Adel', 'hala.adel@email.com', 'hashed_26', '01026667776', '1990-02-14', 'Female', 'Free', NULL, TRUE, '2026-07-05 14:00:00', '2026-07-24 18:30:00'),
('Maged', 'Fathy', 'maged.fathy@email.com', 'hashed_27', '01027778887', '1992-09-30', 'Male', 'Pro', '2026-10-31', TRUE, '2026-07-10 08:30:00', '2026-07-25 10:45:00'),
('Dalia', 'Hussein', 'dalia.hussein@email.com', 'hashed_28', '01028889998', '1988-01-05', 'Female', 'Premium', '2026-12-31', TRUE, '2026-07-15 11:00:00', '2026-07-26 14:10:00'),
('Sherif', 'Ali', 'sherif.ali@email.com', 'hashed_29', '01029990009', '1995-04-18', 'Male', 'Free', NULL, TRUE, '2026-07-20 09:30:00', '2026-07-22 21:20:00'),
('Manal', 'Salah', 'manal.salah@email.com', 'hashed_30', '01030001110', '1991-07-07', 'Female', 'Pro', '2027-03-31', TRUE, '2026-07-25 10:00:00', '2026-07-26 07:30:00'),
('Adam', 'Mohsen', 'adam.mohsen@email.com', 'hashed_31', '01031112221', '1989-11-12', 'Male', 'Premium', '2026-08-31', TRUE, '2026-01-15 13:00:00', '2026-07-20 18:55:00'),
('Eman', 'Rashid', 'eman.rashid@email.com', 'hashed_32', '01032223332', '1994-06-25', 'Female', 'Free', NULL, TRUE, '2026-02-20 14:30:00', '2026-07-21 16:25:00'),
('Nabil', 'Gamal', 'nabil.gamal@email.com', 'hashed_33', '01033334443', '1987-10-31', 'Male', 'Pro', '2026-11-30', TRUE, '2026-03-25 10:00:00', '2026-07-26 09:15:00'),
('Sahar', 'Nader', 'sahar.nader@email.com', 'hashed_34', '01034445554', '1996-02-28', 'Female', 'Premium', '2027-01-31', TRUE, '2026-04-30 11:30:00', '2026-07-24 13:40:00'),
('Raed', 'Zaki', 'raed.zaki@email.com', 'hashed_35', '01035556665', '1990-08-19', 'Male', 'Free', NULL, TRUE, '2026-05-20 12:00:00', '2026-07-22 20:10:00');

-- More users to reach 100+
INSERT INTO users (first_name, last_name, email, password_hash, phone, date_of_birth, gender, subscription_type, subscription_expiry, is_active, created_at, last_login) VALUES
('Mai', 'Sobhi', 'mai.sobhi@email.com', 'hashed_36', '01036667776', '1993-03-07', 'Female', 'Pro', '2026-09-30', TRUE, '2026-06-05 09:00:00', '2026-07-25 17:35:00'),
('Hossam', 'Tarek', 'hossam.tarek@email.com', 'hashed_37', '01037778887', '1986-12-01', 'Male', 'Premium', '2026-12-31', TRUE, '2026-06-15 10:30:00', '2026-07-23 22:50:00'),
('Rehab', 'Sami', 'rehab.sami@email.com', 'hashed_38', '01038889998', '1992-05-29', 'Female', 'Free', NULL, TRUE, '2026-07-01 11:00:00', '2026-07-26 16:20:00'),
('Tariq', 'Mahmoud', 'tariq.mahmoud@email.com', 'hashed_39', '01039990009', '1989-09-23', 'Male', 'Pro', '2026-10-31', TRUE, '2026-07-05 14:30:00', '2026-07-24 19:30:00'),
('Nermine', 'Adel', 'nermine.adel@email.com', 'hashed_40', '01040001110', '1995-07-14', 'Female', 'Premium', '2027-02-28', TRUE, '2026-07-10 08:00:00', '2026-07-26 10:45:00'),
('Amal', 'Khater', 'amal.khater@email.com', 'hashed_41', '01041112221', '1988-11-02', 'Female', 'Free', NULL, TRUE, '2026-07-15 15:00:00', '2026-07-25 20:10:00'),
('Wael', 'Hafez', 'wael.hafez@email.com', 'hashed_42', '01042223332', '1991-04-20', 'Male', 'Pro', '2026-08-31', TRUE, '2026-07-20 09:30:00', '2026-07-22 18:40:00'),
('Doha', 'Said', 'doha.said@email.com', 'hashed_43', '01043334443', '1994-10-08', 'Female', 'Premium', '2026-11-30', TRUE, '2026-07-25 10:00:00', '2026-07-26 08:20:00'),
('Gamal', 'Moussa', 'gamal.moussa@email.com', 'hashed_44', '01044445554', '1987-02-16', 'Male', 'Free', NULL, TRUE, '2026-01-20 12:00:00', '2026-07-21 14:15:00'),
('Hoda', 'Fouad', 'hoda.fouad@email.com', 'hashed_45', '01045556665', '1993-08-03', 'Female', 'Pro', '2027-01-31', TRUE, '2026-02-10 13:30:00', '2026-07-24 16:50:00'),
('Ayman', 'Nabil', 'ayman.nabil@email.com', 'hashed_46', '01046667776', '1986-06-27', 'Male', 'Premium', '2026-12-31', TRUE, '2026-03-01 08:00:00', '2026-07-25 22:10:00'),
('Ghada', 'Ragab', 'ghada.ragab@email.com', 'hashed_47', '01047778887', '1996-01-09', 'Female', 'Free', NULL, TRUE, '2026-03-15 11:00:00', '2026-07-26 13:40:00'),
('Kamal', 'Yassin', 'kamal.yassin@email.com', 'hashed_48', '01048889998', '1990-07-30', 'Male', 'Pro', '2026-09-30', TRUE, '2026-04-01 14:00:00', '2026-07-23 19:55:00'),
('Nadia', 'Kamel', 'nadia.kamel@email.com', 'hashed_49', '01049990009', '1989-12-14', 'Female', 'Premium', '2027-02-28', TRUE, '2026-04-15 10:30:00', '2026-07-26 11:25:00'),
('Eslam', 'Fathi', 'eslam.fathi@email.com', 'hashed_50', '01050001110', '1992-09-08', 'Male', 'Free', NULL, TRUE, '2026-05-01 09:00:00', '2026-07-22 17:30:00'),
('Mervat', 'Sami', 'mervat.sami@email.com', 'hashed_51', '01051112221', '1995-11-22', 'Female', 'Pro', '2026-10-31', TRUE, '2026-05-15 12:30:00', '2026-07-25 15:45:00'),
('Sameh', 'Abdul', 'sameh.abdul@email.com', 'hashed_52', '01052223332', '1988-03-19', 'Male', 'Premium', '2026-08-31', TRUE, '2026-06-01 10:00:00', '2026-07-24 20:20:00'),
('Rasha', 'Medhat', 'rasha.medhat@email.com', 'hashed_53', '01053334443', '1994-05-17', 'Female', 'Free', NULL, TRUE, '2026-06-15 14:30:00', '2026-07-26 09:35:00'),
('Ibrahim', 'Nasser', 'ibrahim.nasser@email.com', 'hashed_54', '01054445554', '1987-10-10', 'Male', 'Pro', '2026-11-30', TRUE, '2026-07-01 08:00:00', '2026-07-23 22:15:00'),
('Maha', 'Sobhy', 'maha.sobhy@email.com', 'hashed_55', '01055556665', '1991-06-02', 'Female', 'Premium', '2027-01-31', TRUE, '2026-07-10 11:00:00', '2026-07-26 14:55:00');

-- 45 more users to reach exactly 100
INSERT INTO users (first_name, last_name, email, password_hash, phone, date_of_birth, gender, subscription_type, subscription_expiry, is_active, created_at, last_login) VALUES
('Ziad', 'Hassan', 'ziad.hassan@email.com', 'hashed_56', '01056667776', '1993-08-25', 'Male', 'Free', NULL, TRUE, '2026-01-25 13:00:00', '2026-07-20 18:20:00'),
('Omnia', 'Ahmed', 'omnia.ahmed@email.com', 'hashed_57', '01057778887', '1990-02-14', 'Female', 'Pro', '2026-12-31', TRUE, '2026-02-15 09:30:00', '2026-07-21 16:40:00'),
('Atef', 'Mahmoud', 'atef.mahmoud@email.com', 'hashed_58', '01058889998', '1986-07-07', 'Male', 'Premium', '2026-09-30', TRUE, '2026-03-20 11:00:00', '2026-07-22 13:10:00'),
('Nihal', 'Kamal', 'nihal.kamal@email.com', 'hashed_59', '01059990009', '1996-11-19', 'Female', 'Free', NULL, TRUE, '2026-04-25 14:30:00', '2026-07-25 20:30:00'),
('Sayed', 'Ali', 'sayed.ali@email.com', 'hashed_60', '01060001110', '1989-04-03', 'Male', 'Pro', '2026-10-31', TRUE, '2026-05-30 08:00:00', '2026-07-26 10:15:00'),
('Yasmin', 'Sherif', 'yasmin.sherif@email.com', 'hashed_61', '01061112221', '1994-09-28', 'Female', 'Premium', '2027-03-31', TRUE, '2026-06-10 12:00:00', '2026-07-24 19:45:00'),
('Osama', 'Nabil', 'osama.nabil@email.com', 'hashed_62', '01062223332', '1987-12-12', 'Male', 'Free', NULL, TRUE, '2026-06-25 09:00:00', '2026-07-23 17:35:00'),
('Eman', 'Salah', 'eman.salah@email.com', 'hashed_63', '01063334443', '1992-05-21', 'Female', 'Pro', '2026-08-31', TRUE, '2026-07-05 14:00:00', '2026-07-26 12:50:00'),
('Fady', 'Girgis', 'fady.girgis@email.com', 'hashed_64', '01064445554', '1990-10-15', 'Male', 'Premium', '2026-11-30', TRUE, '2026-07-12 10:30:00', '2026-07-25 16:15:00'),
('Rania', 'Fathy', 'rania.fathy@email.com', 'hashed_65', '01065556665', '1995-03-09', 'Female', 'Free', NULL, TRUE, '2026-07-18 11:00:00', '2026-07-26 07:40:00'),
('Mohsen', 'Ibrahim', 'mohsen.ibrahim@email.com', 'hashed_66', '01066667776', '1988-06-06', 'Male', 'Pro', '2027-01-31', TRUE, '2026-01-30 15:00:00', '2026-07-22 21:20:00'),
('Hanan', 'Youssef', 'hanan.youssef@email.com', 'hashed_67', '01067778887', '1993-11-30', 'Female', 'Premium', '2026-12-31', TRUE, '2026-02-20 08:30:00', '2026-07-25 14:50:00'),
('Magdy', 'Hussein', 'magdy.hussein@email.com', 'hashed_68', '01068889998', '1986-08-23', 'Male', 'Free', NULL, TRUE, '2026-03-25 10:00:00', '2026-07-24 18:10:00'),
('Safaa', 'Fouad', 'safaa.fouad@email.com', 'hashed_69', '01069990009', '1991-01-17', 'Female', 'Pro', '2026-09-30', TRUE, '2026-04-20 12:30:00', '2026-07-26 13:25:00'),
('Waleed', 'Kamel', 'waleed.kamel@email.com', 'hashed_70', '01070001110', '1989-04-11', 'Male', 'Premium', '2027-02-28', TRUE, '2026-05-15 14:00:00', '2026-07-23 19:50:00');

-- Final 30 users to complete 100
INSERT INTO users (first_name, last_name, email, password_hash, phone, date_of_birth, gender, subscription_type, subscription_expiry, is_active, created_at, last_login) VALUES
('Soheir', 'Rashad', 'soheir.rashad@email.com', 'hashed_71', '01071112221', '1994-07-19', 'Female', 'Free', NULL, TRUE, '2026-06-05 09:30:00', '2026-07-26 11:40:00'),
('Rami', 'Sobhy', 'rami.sobhy@email.com', 'hashed_72', '01072223332', '1987-10-03', 'Male', 'Pro', '2026-10-31', TRUE, '2026-06-20 11:00:00', '2026-07-25 17:20:00'),
('Asmaa', 'Mokhtar', 'asmaa.mokhtar@email.com', 'hashed_73', '01073334443', '1996-02-25', 'Female', 'Premium', '2026-08-31', TRUE, '2026-07-01 08:00:00', '2026-07-24 20:55:00'),
('Karim', 'Nader', 'karim.nader@email.com', 'hashed_74', '01074445554', '1990-12-14', 'Male', 'Free', NULL, TRUE, '2026-07-08 14:30:00', '2026-07-26 09:10:00'),
('Mona', 'Sabry', 'mona.sabry@email.com', 'hashed_75', '01075556665', '1988-05-28', 'Female', 'Pro', '2026-11-30', TRUE, '2026-07-14 10:00:00', '2026-07-23 22:30:00'),
('Hany', 'Fathi', 'hany.fathi@email.com', 'hashed_76', '01076667776', '1993-09-12', 'Male', 'Premium', '2027-01-31', TRUE, '2026-07-20 13:00:00', '2026-07-25 16:45:00'),
('Sanaa', 'Hassan', 'sanaa.hassan@email.com', 'hashed_77', '01077778887', '1991-06-09', 'Female', 'Free', NULL, TRUE, '2026-01-10 09:00:00', '2026-07-24 18:30:00'),
('Fouad', 'Gamal', 'fouad.gamal@email.com', 'hashed_78', '01078889998', '1986-11-02', 'Male', 'Pro', '2026-09-30', TRUE, '2026-02-05 12:30:00', '2026-07-26 14:15:00'),
('Nashwa', 'Magdy', 'nashwa.magdy@email.com', 'hashed_79', '01079990009', '1995-04-16', 'Female', 'Premium', '2026-12-31', TRUE, '2026-03-10 10:00:00', '2026-07-23 19:30:00'),
('Alaa', 'Moussa', 'alaa.moussa@email.com', 'hashed_80', '01080001110', '1989-08-07', 'Male', 'Free', NULL, TRUE, '2026-04-15 14:30:00', '2026-07-25 21:10:00'),
('Eman', 'Sayed', 'eman.sayed@email.com', 'hashed_81', '01081112221', '1992-10-31', 'Female', 'Pro', '2026-10-31', TRUE, '2026-05-20 08:00:00', '2026-07-26 12:30:00'),
('Hussein', 'Ali', 'hussein.ali@email.com', 'hashed_82', '01082223332', '1987-03-15', 'Male', 'Premium', '2027-02-28', TRUE, '2026-06-25 11:30:00', '2026-07-24 17:40:00'),
('Gihan', 'Sherif', 'gihan.sherif@email.com', 'hashed_83', '01083334443', '1994-07-04', 'Female', 'Free', NULL, TRUE, '2026-07-05 09:00:00', '2026-07-26 08:55:00'),
('Tamer', 'Hassan', 'tamer.hassan@email.com', 'hashed_84', '01084445554', '1990-12-22', 'Male', 'Pro', '2026-08-31', TRUE, '2026-07-12 14:00:00', '2026-07-25 15:30:00'),
('Nermeen', 'Salah', 'nermeen.salah@email.com', 'hashed_85', '01085556665', '1996-05-18', 'Female', 'Premium', '2026-11-30', TRUE, '2026-07-18 10:30:00', '2026-07-26 10:20:00'),
('Ahmed', 'Nader', 'ahmed.nader@email.com', 'hashed_86', '01086667776', '1988-09-09', 'Male', 'Free', NULL, TRUE, '2026-01-15 08:00:00', '2026-07-22 20:00:00'),
('Mariam', 'Fouad', 'mariam.fouad@email.com', 'hashed_87', '01087778887', '1993-01-27', 'Female', 'Pro', '2026-12-31', TRUE, '2026-02-20 12:30:00', '2026-07-25 19:15:00'),
('Osman', 'Kamel', 'osman.kamel@email.com', 'hashed_88', '01088889998', '1986-06-11', 'Male', 'Premium', '2026-09-30', TRUE, '2026-03-25 09:00:00', '2026-07-24 16:50:00'),
('Dina', 'Girgis', 'dina.girgis@email.com', 'hashed_89', '01089990009', '1991-11-05', 'Female', 'Free', NULL, TRUE, '2026-04-30 14:00:00', '2026-07-26 11:45:00'),
('Moustafa', 'Hussein', 'moustafa.hussein@email.com', 'hashed_90', '01090001110', '1989-07-19', 'Male', 'Pro', '2027-01-31', TRUE, '2026-05-15 10:00:00', '2026-07-23 18:20:00'),
('Samia', 'Ali', 'samia.ali@email.com', 'hashed_91', '01091112221', '1995-02-14', 'Female', 'Premium', '2026-10-31', TRUE, '2026-06-10 13:30:00', '2026-07-26 13:55:00'),
('Nagy', 'Mohamed', 'nagy.mohamed@email.com', 'hashed_92', '01092223332', '1987-10-08', 'Male', 'Free', NULL, TRUE, '2026-06-25 08:00:00', '2026-07-25 20:40:00'),
('Rana', 'Sobhy', 'rana.sobhy@email.com', 'hashed_93', '01093334443', '1992-04-29', 'Female', 'Pro', '2026-08-31', TRUE, '2026-07-05 11:00:00', '2026-07-24 14:10:00'),
('Sherif', 'Nasser', 'sherif.nasser@email.com', 'hashed_94', '01094445554', '1990-08-03', 'Male', 'Premium', '2026-11-30', TRUE, '2026-07-12 14:30:00', '2026-07-26 09:50:00'),
('Heba', 'Magdy', 'heba.magdy@email.com', 'hashed_95', '01095556665', '1994-12-12', 'Female', 'Free', NULL, TRUE, '2026-07-18 09:30:00', '2026-07-25 16:25:00'),
('Mamdouh', 'Ibrahim', 'mamdouh.ibrahim@email.com', 'hashed_96', '01096667776', '1986-03-22', 'Male', 'Pro', '2026-09-30', TRUE, '2026-07-22 12:00:00', '2026-07-26 12:10:00'),
('Sahar', 'Kamel', 'sahar.kamel@email.com', 'hashed_97', '01097778887', '1991-11-19', 'Female', 'Premium', '2027-02-28', TRUE, '2026-07-24 10:00:00', '2026-07-25 17:55:00'),
('Ramy', 'Gamal', 'ramy.gamal@email.com', 'hashed_98', '01098889998', '1989-05-07', 'Male', 'Free', NULL, TRUE, '2026-07-25 14:30:00', '2026-07-26 08:15:00'),
('Madiha', 'Sayed', 'madiha.sayed@email.com', 'hashed_99', '01099990009', '1993-09-24', 'Female', 'Pro', '2026-10-31', TRUE, '2026-07-26 09:00:00', '2026-07-26 15:20:00'),
('Zakaria', 'Hassan', 'zakaria.hassan@email.com', 'hashed_100', '01100001110', '1988-02-16', 'Male', 'Premium', '2026-12-31', TRUE, '2026-07-26 11:30:00', '2026-07-26 14:45:00');

-- =====================================================
-- 2. Generate 100+ User Profiles
-- =====================================================
INSERT INTO user_profiles (user_id, bio, fitness_goal, fitness_level, height_cm, weight_kg, preferred_workout_time)
SELECT 
    user_id,
    CONCAT('Fitness enthusiast since ', YEAR(created_at)),
    CASE FLOOR(1 + RAND() * 5)
        WHEN 1 THEN 'Lose Weight'
        WHEN 2 THEN 'Build Muscle'
        WHEN 3 THEN 'Stay Fit'
        WHEN 4 THEN 'Marathon'
        ELSE 'Other'
    END,
    CASE FLOOR(1 + RAND() * 4)
        WHEN 1 THEN 'Beginner'
        WHEN 2 THEN 'Intermediate'
        WHEN 3 THEN 'Advanced'
        ELSE 'Expert'
    END,
    ROUND(150 + RAND() * 40, 2),
    ROUND(50 + RAND() * 40, 2),
    CASE FLOOR(1 + RAND() * 4)
        WHEN 1 THEN 'Morning'
        WHEN 2 THEN 'Afternoon'
        WHEN 3 THEN 'Evening'
        ELSE 'Night'
    END
FROM users
WHERE user_id NOT IN (SELECT user_id FROM user_profiles);

-- =====================================================
-- 3. Generate 100+ Devices
-- =====================================================
INSERT INTO devices (user_id, device_name, device_type, device_model, os_version, app_version, is_active, last_seen)
SELECT
    user_id,
    CASE FLOOR(1 + RAND() * 4)
        WHEN 1 THEN 'iPhone 14 Pro'
        WHEN 2 THEN 'Samsung Galaxy S23'
        WHEN 3 THEN 'Google Pixel 7'
        ELSE 'MacBook Pro'
    END,
    CASE FLOOR(1 + RAND() * 4)
        WHEN 1 THEN 'iOS'
        WHEN 2 THEN 'Android'
        WHEN 3 THEN 'Web'
        ELSE 'SmartWatch'
    END,
    CASE FLOOR(1 + RAND() * 5)
        WHEN 1 THEN 'iPhone14,2'
        WHEN 2 THEN 'SM-S918B'
        WHEN 3 THEN 'Pixel7'
        WHEN 4 THEN 'Mac14,2'
        ELSE 'Watch6'
    END,
    CASE FLOOR(1 + RAND() * 3)
        WHEN 1 THEN 'iOS 17.2'
        WHEN 2 THEN 'Android 14'
        ELSE 'macOS 14.2'
    END,
    CONCAT(FLOOR(2 + RAND() * 1), '.', FLOOR(RAND() * 10), '.', FLOOR(RAND() * 10)),
    TRUE,
    DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 30) DAY)
FROM users;

-- =====================================================
-- 4. Generate 200+ Device Logs
-- =====================================================
INSERT INTO device_logs (device_id, user_id, log_type, log_details, ip_address, user_agent)
SELECT
    d.device_id,
    d.user_id,
    CASE FLOOR(1 + RAND() * 6)
        WHEN 1 THEN 'Login'
        WHEN 2 THEN 'Logout'
        WHEN 3 THEN 'Session Start'
        WHEN 4 THEN 'Session End'
        WHEN 5 THEN 'App Crash'
        ELSE 'Sync'
    END,
    CASE FLOOR(1 + RAND() * 4)
        WHEN 1 THEN 'User activity logged'
        WHEN 2 THEN 'Background sync completed'
        WHEN 3 THEN 'User viewed dashboard'
        ELSE 'Workout data synced'
    END,
    CONCAT('192.168.', FLOOR(RAND() * 255), '.', FLOOR(RAND() * 255)),
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
FROM devices d
CROSS JOIN (SELECT 1 UNION SELECT 2 UNION SELECT 3) AS numbers
LIMIT 200;

-- =====================================================
-- 5. Generate 50+ Subscriptions
-- =====================================================
INSERT INTO subscriptions (user_id, plan_type, price, currency, start_date, end_date, is_active, auto_renew, payment_method)
SELECT
    user_id,
    CASE FLOOR(1 + RAND() * 5)
        WHEN 1 THEN 'Free'
        WHEN 2 THEN 'Premium Monthly'
        WHEN 3 THEN 'Premium Yearly'
        WHEN 4 THEN 'Pro Monthly'
        ELSE 'Pro Yearly'
    END,
    CASE FLOOR(1 + RAND() * 4)
        WHEN 1 THEN 0
        WHEN 2 THEN 14.99
        WHEN 3 THEN 29.99
        ELSE 49.99
    END,
    'USD',
    DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 180) DAY),
    DATE_ADD(DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 180) DAY), INTERVAL FLOOR(1 + RAND() * 12) MONTH),
    CASE WHEN RAND() > 0.3 THEN TRUE ELSE FALSE END,
    CASE WHEN RAND() > 0.5 THEN TRUE ELSE FALSE END,
    CASE FLOOR(1 + RAND() * 5)
        WHEN 1 THEN 'Credit Card'
        WHEN 2 THEN 'PayPal'
        WHEN 3 THEN 'Apple Pay'
        WHEN 4 THEN 'Google Pay'
        ELSE 'Bank Transfer'
    END
FROM users
WHERE RAND() > 0.3
LIMIT 50;

-- =====================================================
-- 6. Generate 100+ Payments
-- =====================================================
INSERT INTO payments (user_id, subscription_id, amount, currency, payment_method, transaction_id, payment_status, payment_date, notes)
SELECT
    u.user_id,
    s.subscription_id,
    s.price,
    s.currency,
    s.payment_method,
    CONCAT('TXN', FLOOR(100000 + RAND() * 899999)),
    CASE FLOOR(1 + RAND() * 4)
        WHEN 1 THEN 'Completed'
        WHEN 2 THEN 'Completed'
        WHEN 3 THEN 'Completed'
        ELSE 'Failed'
    END,
    DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 90) DAY),
    'Payment processed automatically'
FROM users u
JOIN subscriptions s ON u.user_id = s.user_id
WHERE RAND() > 0.2
LIMIT 100;

-- =====================================================
-- 7. Generate 50+ Invoices
-- =====================================================
INSERT INTO invoices (user_id, payment_id, invoice_number, amount, currency, issue_date, due_date, status, pdf_url)
SELECT
    p.user_id,
    p.payment_id,
    CONCAT('INV-', YEAR(p.payment_date), '-', LPAD(FLOOR(1 + RAND() * 9999), 4, '0')),
    p.amount,
    p.currency,
    DATE(p.payment_date),
    DATE_ADD(DATE(p.payment_date), INTERVAL 15 DAY),
    CASE WHEN p.payment_status = 'Completed' THEN 'Paid' ELSE 'Unpaid' END,
    CONCAT('https://storage.fitops.com/invoices/', p.transaction_id, '.pdf')
FROM payments p
WHERE RAND() > 0.3
LIMIT 50;

-- =====================================================
-- 8. Generate 500+ Workouts
-- =====================================================
INSERT INTO workouts (user_id, activity_type, duration_mins, calories_burned, distance_km, heart_rate_avg, workout_date, notes)
SELECT
    u.user_id,
    CASE FLOOR(1 + RAND() * 5)
        WHEN 1 THEN 'Running'
        WHEN 2 THEN 'Cycling'
        WHEN 3 THEN 'Swimming'
        WHEN 4 THEN 'Yoga'
        ELSE 'Weightlifting'
    END,
    FLOOR(10 + RAND() * 90),
    ROUND(50 + RAND() * 500, 2),
    CASE WHEN RAND() > 0.5 THEN ROUND(1 + RAND() * 20, 2) ELSE NULL END,
    FLOOR(60 + RAND() * 100),
    DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 180) DAY),
    CASE FLOOR(1 + RAND() * 4)
        WHEN 1 THEN 'Great workout!'
        WHEN 2 THEN 'Felt tired but pushed through'
        WHEN 3 THEN 'New personal best!'
        ELSE NULL
    END
FROM users u
CROSS JOIN (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5) AS numbers
WHERE RAND() > 0.3
LIMIT 500;

-- =====================================================
-- 9. Generate 50+ Incidents
-- =====================================================
INSERT INTO incidents (user_id, device_id, title, description, issue_type, severity, status, reported_at, resolved_at, assigned_to, resolution_notes)
SELECT
    u.user_id,
    d.device_id,
    CASE FLOOR(1 + RAND() * 7)
        WHEN 1 THEN 'App crashes during workout'
        WHEN 2 THEN 'Cannot sync workout data'
        WHEN 3 THEN 'Login failed'
        WHEN 4 THEN 'Payment declined'
        WHEN 5 THEN 'Data loss after update'
        ELSE 'Performance issues'
    END,
    CONCAT('User reported issue with ', 
        CASE FLOOR(1 + RAND() * 3)
            WHEN 1 THEN 'app version 2.4.0'
            WHEN 2 THEN 'after iOS update'
            ELSE 'during peak hours'
        END),
    CASE FLOOR(1 + RAND() * 7)
        WHEN 1 THEN 'App Crash'
        WHEN 2 THEN 'Sync Error'
        WHEN 3 THEN 'Login Issue'
        WHEN 4 THEN 'Payment Failed'
        WHEN 5 THEN 'Data Loss'
        ELSE 'Performance Issue'
    END,
    CASE FLOOR(1 + RAND() * 4)
        WHEN 1 THEN 'Critical'
        WHEN 2 THEN 'High'
        WHEN 3 THEN 'Medium'
        ELSE 'Low'
    END,
    CASE FLOOR(1 + RAND() * 5)
        WHEN 1 THEN 'New'
        WHEN 2 THEN 'Open'
        WHEN 3 THEN 'In Progress'
        WHEN 4 THEN 'Resolved'
        ELSE 'Closed'
    END,
    DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 60) DAY),
    CASE WHEN RAND() > 0.4 THEN DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 30) DAY) ELSE NULL END,
    CASE FLOOR(1 + RAND() * 3)
        WHEN 1 THEN 'Support Team'
        WHEN 2 THEN 'Dev Team'
        ELSE 'QA Team'
    END,
    CASE WHEN RAND() > 0.5 THEN 'Issue resolved by updating app version' ELSE NULL END
FROM users u
LEFT JOIN devices d ON u.user_id = d.user_id
WHERE RAND() > 0.6
LIMIT 50;

-- =====================================================
-- 10. Generate Incident History
-- =====================================================
INSERT INTO incident_history (incident_id, old_status, new_status, notes, changed_by)
SELECT
    i.incident_id,
    'New',
    i.status,
    CASE WHEN i.status = 'Resolved' THEN 'Issue resolved successfully' ELSE 'Status updated' END,
    i.assigned_to
FROM incidents i
WHERE RAND() > 0.3
LIMIT 30;

-- =====================================================
-- 11. Generate Audit Logs
-- =====================================================
INSERT INTO audit_log (table_name, record_id, operation, old_data, new_data, changed_by)
SELECT
    CASE FLOOR(1 + RAND() * 3)
        WHEN 1 THEN 'users'
        WHEN 2 THEN 'subscriptions'
        ELSE 'workouts'
    END,
    u.user_id,
    CASE FLOOR(1 + RAND() * 3)
        WHEN 1 THEN 'INSERT'
        WHEN 2 THEN 'UPDATE'
        ELSE 'DELETE'
    END,
    NULL,
    JSON_OBJECT('operation', 'data_loaded', 'timestamp', NOW()),
    'System'
FROM users u
WHERE RAND() > 0.5
LIMIT 100;

-- =====================================================
-- 12. Generate Error Logs
-- =====================================================
INSERT INTO error_log (error_code, error_message, module, severity, user_id, ip_address, user_agent, logged_at, resolved, resolution_notes)
SELECT
    CASE FLOOR(1 + RAND() * 3)
        WHEN 1 THEN 500
        WHEN 2 THEN 404
        ELSE 503
    END,
    CASE FLOOR(1 + RAND() * 4)
        WHEN 1 THEN 'Database connection timeout'
        WHEN 2 THEN 'User not found in cache'
        WHEN 3 THEN 'API rate limit exceeded'
        ELSE 'Service unavailable'
    END,
    CASE FLOOR(1 + RAND() * 3)
        WHEN 1 THEN 'WorkoutService'
        WHEN 2 THEN 'UserService'
        ELSE 'PaymentService'
    END,
    CASE FLOOR(1 + RAND() * 4)
        WHEN 1 THEN 'Info'
        WHEN 2 THEN 'Warning'
        WHEN 3 THEN 'Error'
        ELSE 'Critical'
    END,
    u.user_id,
    CONCAT('192.168.', FLOOR(RAND() * 255), '.', FLOOR(RAND() * 255)),
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
    DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 30) DAY),
    CASE WHEN RAND() > 0.6 THEN TRUE ELSE FALSE END,
    CASE WHEN RAND() > 0.6 THEN 'Error resolved by restarting service' ELSE NULL END
FROM users u
WHERE RAND() > 0.7
LIMIT 50;

-- =====================================================
-- 13. Verification Queries
-- =====================================================

-- Check user count
SELECT COUNT(*) AS total_users FROM users;

-- Check workout count
SELECT COUNT(*) AS total_workouts FROM workouts;

-- Check incident count
SELECT COUNT(*) AS total_incidents FROM incidents;

-- Check subscription distribution
SELECT subscription_type, COUNT(*) AS count 
FROM users 
GROUP BY subscription_type;

-- Check active users vs inactive
SELECT 
    is_active,
    COUNT(*) AS count 
FROM users 
GROUP BY is_active;

-- Sample JOIN query
SELECT 
    u.first_name,
    u.last_name,
    COUNT(w.workout_id) AS workout_count,
    ROUND(AVG(w.calories_burned), 2) AS avg_calories
FROM users u
LEFT JOIN workouts w ON u.user_id = w.user_id
GROUP BY u.user_id
HAVING workout_count > 0
ORDER BY avg_calories DESC
LIMIT 10;

-- Incident summary by severity
SELECT 
    severity,
    COUNT(*) AS count,
    ROUND(AVG(DATEDIFF(resolved_at, reported_at)), 2) AS avg_resolution_days
FROM incidents
WHERE resolved_at IS NOT NULL
GROUP BY severity
ORDER BY severity DESC;