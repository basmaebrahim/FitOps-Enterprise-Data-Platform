بالانجلش
🏋️ FitOps Enterprise Data Platform
An enterprise-grade database project for a fitness application, designed and developed by Basma Ibrahim Mohamed
Date: 2026-07-28

📌 Overview
This project simulates a data platform for a virtual enterprise operating in the fitness application space (FitOps).
It includes a fully integrated database system that covers:

Operational Layer (OLTP)

Analytical Layer (OLAP)

Incident & Issue Tracking System

Automated Audit Logging System

ETL Pipeline for Data Integration

Performance Optimization using Indexes

🗂️ Project Structure
text
FitOps-Enterprise-Data-Platform/
│
├── sql/
│   ├── schema/                # Database schema (DDL)
│   ├── data/                  # Sample data (100+ users)
│   ├── queries/               # Analytical queries
│   ├── procedures/            # Stored Procedures
│   ├── triggers/              # Triggers
│   ├── indexes/               # Performance tuning
│   └── etl/                   # ETL Pipeline
│
├── docs/                      # Documentation
├── diagrams/                  # ERD (Entity Relationship Diagram)
└── README.md                  # Project description
📊 Tables
Table	Description
users	Core user account data
user_profiles	Detailed user profile information
devices	User devices
device_logs	Device activity logs
workouts	Workout records
incidents	Complaints and system issues
incident_history	Incident status tracking
subscriptions	Subscription plans
payments	Payment transactions
invoices	Invoices
audit_log	Change tracking log
error_log	System error log
📈 Stored Procedures
Name	Description
Get_User_Activity_Report	Comprehensive user activity report
Update_Daily_Aggregates	Daily statistics update
Archive_Old_Data	Archiving old records
Get_Incident_Summary	Incident analytics report
Get_User_Workout_History	User workout history
Get_Subscription_Report	Subscription and revenue analysis
Run_ETL	Full ETL pipeline execution
⚙️ Triggers
Name	Event	Description
users_after_insert	INSERT	Log new users to Audit Log
users_after_update	UPDATE	Log changes to user data
users_before_delete	DELETE	Log deletion before execution
prevent_negative_calories	INSERT	Prevent negative calorie entries
auto_update_last_login	INSERT	Automatically update last login time
validate_user_email	INSERT	Validate email format before insert
🚀 ETL Pipeline
The ETL process is executed using Run_ETL and includes:

Extracting data from OLTP

Transforming into a Star Schema model

Loading into the OLAP layer

Logging the operation in etl_log

⚡ Performance Optimization
A total of 34 Indexes were added to optimize query performance on:

users

workouts

incidents

payments

devices

subscriptions

audit_log

device_logs

🧪 How to Run the Project
Execute SQL files in the following order:

bash
schema/01_users_table.sql
schema/02_all_tables.sql
data/03_mass_data.sql
procedures/01_get_user_activity_report.sql
...
triggers/01_audit_log_trigger.sql
indexes/01_create_indexes.sql
etl/01_run_etl.sql
👩‍💻 Technologies Used
SQL (MySQL)

Stored Procedures

Triggers

ETL

Star Schema (Data Warehouse)

Performance Tuning (Indexes)

Git & GitHub

📬 Connect with Me
GitHub: github.com/basmaebrahim

Project Link: FitOps-Enterprise-Data-Platform

This project was built as part of my Data Engineering portfolio
and demonstrates practical experience in enterprise-level database design and management.

