import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these would typically come from environment variables or config
        connection_params = {
            'host': 'localhost',      # Database host
            'database': 'your_database_name',  # Database name
            'user': 'your_username',           # Database user
            'password': 'your_password',       # Database password
            'port': '5432'                    # Port number (default is 5432)
        }
        
        # Establish the connection
        conn = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Test the connection by executing a simple query
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL database: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error: {e}")
        return False

def connect_with_error_handling():
    """
    Alternative connection method with better error handling
    """
    conn = None
    try:
        conn = psycopg2.connect(
            host="localhost",
            database="your_database_name",
            user="your_username",
            password="your_password",
            port="5432"
        )
        
        cur = conn.cursor()
        cur.execute("SELECT current_database();")
        db_name = cur.fetchone()
        print(f"Successfully connected to database: {db_name[0]}")
        
        # Close cursor
        cur.close()
        
    except psycopg2.OperationalError:
        print("Could not connect to the database. Please check your connection parameters.")
    except psycopg2.Error as e:
        print(f"Database error occurred: {e}")
    finally:
        # Close the connection
        if conn:
            conn.close()
            print("Database connection closed.")

if __name__ == "__main__":
    print("Attempting to connect to PostgreSQL...")
    connect_to_postgres()
    
    print("\nTrying alternative connection method...")
    connect_with_error_handling()