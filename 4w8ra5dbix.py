import mysql.connector
import random
import string

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query.
    Note: You'll need to install mysql-connector-python package first.
    """
    try:
        # Establish connection to MySQL
        # Note: Replace these credentials with your actual MySQL connection details
        connection = mysql.connector.connect(
            host='localhost',  # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',  # Replace with your MySQL username
            password='your_password'  # Replace with your MySQL password
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute a SELECT query (example: SELECT all from a table)
            # Replace 'your_table' with the actual table name
            select_query = "SELECT * FROM your_table LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print("Total number of records: ", cursor.rowcount)
            print("Printing each record:")
            for row in records:
                print(row)
                
    except mysql.connector.Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close the connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

# Generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Generate a random filename and save this script to that file
    import os
    import sys
    
    random_filename = generate_random_filename()
    original_script = sys.argv[0]
    
    # Read the current script content
    with open(original_script, 'r') as f:
        script_content = f.read()
    
    # Write to a new file with random name
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script has been saved to: {random_filename}")
    
    # Also execute the MySQL function (will fail if MySQL not available)
    try:
        execute_mysql_select()
    except Exception as e:
        print(f"MySQL connection failed (expected if MySQL not available): {e}")