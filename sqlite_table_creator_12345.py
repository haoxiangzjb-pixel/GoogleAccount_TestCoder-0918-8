import sqlite3
import random
import string

def create_sqlite_table():
    """
    Creates a SQLite database and table with sample data
    """
    # Generate a random database name
    db_name = 'sample_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.db'
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    table_name = 'users'
    cursor.execute(f'''
        CREATE TABLE IF NOT EXISTS {table_name} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # Insert some sample data
    sample_users = [
        ('John Doe', 'john@example.com', 30),
        ('Jane Smith', 'jane@example.com', 25),
        ('Bob Johnson', 'bob@example.com', 35),
        ('Alice Williams', 'alice@example.com', 28)
    ]
    
    cursor.executemany(f'INSERT OR IGNORE INTO {table_name} (name, email, age) VALUES (?, ?, ?)', sample_users)
    
    # Commit changes and close connection
    conn.commit()
    
    # Print confirmation
    print(f"Database '{db_name}' created successfully!")
    print(f"Table '{table_name}' created with {len(sample_users)} sample records.")
    
    # Show the records
    cursor.execute(f'SELECT * FROM {table_name}')
    records = cursor.fetchall()
    print("\nSample records in the table:")
    for record in records:
        print(record)
    
    conn.close()

if __name__ == "__main__":
    create_sqlite_table()