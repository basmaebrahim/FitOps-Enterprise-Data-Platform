import pandas as pd
import numpy as np
from config import execute_query, get_connection
from datetime import datetime, timedelta

class FitOpsETL:
    def __init__(self):
        self.conn = get_connection()
        print(f"✅ ETL Pipeline initialized at {datetime.now()}")
    
    def extract_users(self):
        """Extract user data"""
        query = """
        SELECT 
            user_id,
            first_name,
            last_name,
            email,
            subscription_type,
            is_active,
            created_at,
            last_login
        FROM users
        """
        return pd.read_sql(query, self.conn)
    
    def extract_workouts(self):
        """Extract workout data"""
        query = """
        SELECT 
            workout_id,
            user_id,
            activity_type,
            duration_mins,
            calories_burned,
            distance_km,
            workout_date
        FROM workouts
        """
        return pd.read_sql(query, self.conn)
    
    def extract_incidents(self):
        """Extract incident data"""
        query = """
        SELECT 
            incident_id,
            user_id,
            issue_type,
            severity,
            status,
            reported_at,
            resolved_at
        FROM incidents
        """
        return pd.read_sql(query, self.conn)
    
    def extract_payments(self):
        """Extract payment data"""
        query = """
        SELECT 
            payment_id,
            user_id,
            amount,
            payment_status,
            payment_date
        FROM payments
        WHERE payment_status = 'Completed'
        """
        return pd.read_sql(query, self.conn)
    
    def transform_workout_analytics(self, users_df, workouts_df):
        """Transform data for workout analytics"""
        # Merge users with workouts
        merged = workouts_df.merge(users_df, on='user_id')
        
        # Calculate metrics
        analytics = merged.groupby('user_id').agg({
            'first_name': 'first',
            'last_name': 'first',
            'subscription_type': 'first',
            'workout_id': 'count',
            'duration_mins': 'mean',
            'calories_burned': 'sum',
            'distance_km': 'sum'
        }).rename(columns={
            'workout_id': 'total_workouts',
            'duration_mins': 'avg_duration',
            'calories_burned': 'total_calories',
            'distance_km': 'total_distance'
        }).reset_index()
        
        # Add engagement level
        analytics['engagement_level'] = pd.cut(
            analytics['total_workouts'],
            bins=[0, 5, 15, 30, float('inf')],
            labels=['Onboarding', 'Casual', 'Regular', 'Power User']
        )
        
        return analytics
    
    def transform_incident_analytics(self, incidents_df):
        """Transform incident data"""
        analytics = incidents_df.groupby(['issue_type', 'severity']).agg({
            'incident_id': 'count',
            'resolved_at': lambda x: (pd.to_datetime(x) - pd.to_datetime(incidents_df['reported_at'])).mean().days
        }).rename(columns={
            'incident_id': 'incident_count',
            'resolved_at': 'avg_resolution_days'
        }).reset_index()
        
        return analytics
    
    def transform_revenue_analytics(self, payments_df):
        """Transform revenue data"""
        payments_df['month'] = pd.to_datetime(payments_df['payment_date']).dt.to_period('M')
        
        revenue = payments_df.groupby('month').agg({
            'payment_id': 'count',
            'user_id': 'nunique',
            'amount': ['sum', 'mean']
        }).reset_index()
        
        revenue.columns = ['month', 'total_transactions', 'unique_customers', 'total_revenue', 'avg_transaction']
        revenue['revenue_per_customer'] = revenue['total_revenue'] / revenue['unique_customers']
        
        return revenue
    
    def load_to_csv(self, df, filename):
        """Save DataFrame to CSV"""
        output_path = f'reports/{filename}_{datetime.now().strftime("%Y%m%d")}.csv'
        df.to_csv(output_path, index=False)
        print(f"✅ Saved {filename} to {output_path}")
        return output_path
    
    def run_full_etl(self):
        """Run complete ETL pipeline"""
        print("\n🔄 Starting ETL Pipeline...")
        print("=" * 50)
        
        # Extract
        print("\n📥 Extracting data...")
        users = self.extract_users()
        workouts = self.extract_workouts()
        incidents = self.extract_incidents()
        payments = self.extract_payments()
        
        print(f"   ✅ Extracted {len(users)} users")
        print(f"   ✅ Extracted {len(workouts)} workouts")
        print(f"   ✅ Extracted {len(incidents)} incidents")
        print(f"   ✅ Extracted {len(payments)} payments")
        
        # Transform
        print("\n🔄 Transforming data...")
        workout_analytics = self.transform_workout_analytics(users, workouts)
        incident_analytics = self.transform_incident_analytics(incidents)
        revenue_analytics = self.transform_revenue_analytics(payments)
        
        # Load
        print("\n📤 Loading data...")
        self.load_to_csv(workout_analytics, 'workout_analytics')
        self.load_to_csv(incident_analytics, 'incident_analytics')
        self.load_to_csv(revenue_analytics, 'revenue_analytics')
        self.load_to_csv(users, 'users_export')
        self.load_to_csv(workouts, 'workouts_export')
        
        print("\n" + "=" * 50)
        print("✅ ETL Pipeline Completed Successfully!")
        print(f"   Time: {datetime.now()}")
        
        return {
            'users': users,
            'workouts': workouts,
            'incidents': incidents,
            'payments': payments,
            'workout_analytics': workout_analytics,
            'incident_analytics': incident_analytics,
            'revenue_analytics': revenue_analytics
        }

# Run ETL Pipeline
if __name__ == "__main__":
    etl = FitOpsETL()
    results = etl.run_full_etl()



print("\n📊 Sample Data:")
print("=" * 50)
print("\n👤 Users Sample:")
print(results['users'].head())
print("\n💪 Workouts Sample:")
print(results['workouts'].head())