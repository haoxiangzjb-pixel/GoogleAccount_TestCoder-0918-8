import mysql.connector
import random
import string

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query
    """
    try:
        # Database connection parameters - these would need to be configured for your specific setup
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',  # or your MySQL server address
            'database': 'your_database',
            'raise_on_warnings': True
        }
        
        # Establish connection
        cnx = mysql.connector.connect(**config)
        cursor = cnx.cursor()
        
        # Example SELECT query - modify as needed
        query = "SELECT * FROM your_table LIMIT 10;"
        cursor.execute(query)
        
        # Fetch all results
        results = cursor.fetchall()
        
        # Print results
        for row in results:
            print(row)
        
        # Get column names
        column_names = [desc[0] for desc in cursor.description]
        print(f"Columns: {column_names}")
        
        print(f"Total rows returned: {len(results)}")
        
    except mysql.connector.Error as err:
        print(f"Error: {err}")
        
    finally:
        # Close connections
        if cursor:
            cursor.close()
        if cnx:
            cnx.close()

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"mysql_select_{random_string}.py"

if __name__ == "__main__":
    execute_mysql_select()
    
    # Generate a random filename and save this script with that name
    random_filename = generate_random_filename()
    print(f"This script would be saved with a random name like: {random_filename}")