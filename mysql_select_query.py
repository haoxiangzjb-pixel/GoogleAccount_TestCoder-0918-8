import mysql.connector
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def execute_mysql_select():
    """
    Execute a SELECT query on MySQL database
    Note: You need to update the connection parameters with your actual MySQL credentials
    """
    try:
        # MySQL connection parameters - update these with your actual credentials
        connection = mysql.connector.connect(
            host='localhost',          # Your MySQL host
            database='your_database',  # Your database name
            user='your_username',      # Your MySQL username
            password='your_password'   # Your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Example SELECT query - modify this as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except mysql.connector.Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Script saved to: {random_filename}")
    
    # Execute the MySQL SELECT query
    execute_mysql_select()