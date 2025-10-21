import psycopg2
from psycopg2 import sql
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host (str): Database host
        database (str): Database name
        user (str): Database user
        password (str): Password for the user
        port (int): Database port (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def main():
    # Example usage - replace with your actual database credentials
    print("PostgreSQL Connection Script")
    print("-" * 30)
    
    # Database connection parameters - these should be configured based on your setup
    db_config = {
        'host': 'localhost',  # Replace with your host
        'database': 'your_database',  # Replace with your database name
        'user': 'your_username',  # Replace with your username
        'password': 'your_password'  # Replace with your password
    }
    
    # Connect to the database
    conn = connect_to_postgres(**db_config)
    
    if conn:
        print("Connection successful!")
        # Don't forget to close the connection when done
        conn.close()
    else:
        print("Failed to connect to the database.")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")

if __name__ == "__main__":
    main()