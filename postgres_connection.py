import psycopg2
from psycopg2 import sql
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_postgres_connection_script():
    """Create a PostgreSQL connection script"""
    script_content = '''import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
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
        
        print("Successfully connected to PostgreSQL!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error: {e}")
        return False

if __name__ == "__main__":
    # Example usage - replace with your actual database credentials
    HOST = "localhost"  # or your PostgreSQL server address
    DATABASE = "your_database_name"
    USER = "your_username"
    PASSWORD = "your_password"
    PORT = 5432  # default PostgreSQL port
    
    success = connect_to_postgres(HOST, DATABASE, USER, PASSWORD, PORT)
    
    if success:
        print("Database connection test completed successfully!")
    else:
        print("Database connection test failed!")
        sys.exit(1)
'''
    return script_content

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    full_path = f"/workspace/{random_filename}"
    
    # Create the PostgreSQL connection script
    script_content = create_postgres_connection_script()
    
    # Write the script to the randomly named file
    with open(full_path, 'w') as file:
        file.write(script_content)
    
    print(f"PostgreSQL connection script saved to: {full_path}")
    return full_path

if __name__ == "__main__":
    filepath = main()