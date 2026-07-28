import mysql.connector
import pandas as pd
from datetime import datetime

# Database Configuration
DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': '5421',
    'database': 'FitOps_DB'
}

def get_connection():
    """Establish connection to MySQL database"""
    return mysql.connector.connect(**DB_CONFIG)

def execute_query(query):
    """Execute SQL query and return results as DataFrame"""
    conn = get_connection()
    try:
        df = pd.read_sql(query, conn)
        return df
    finally:
        conn.close()

def execute_stored_procedure(proc_name, params=None):
    """Execute stored procedure and return results"""
    conn = get_connection()
    cursor = conn.cursor()
    try:
        if params:
            cursor.callproc(proc_name, params)
        else:
            cursor.callproc(proc_name)
        
        # Get results from the procedure
        for result in cursor.stored_results():
            df = pd.DataFrame(result.fetchall())
            return df
    finally:
        cursor.close()
        conn.close()

print(f"✅ Database connection configured at {datetime.now()}")