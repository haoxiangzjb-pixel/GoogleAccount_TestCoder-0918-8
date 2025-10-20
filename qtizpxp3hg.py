#!/usr/bin/env python3
"""
Python script that creates a SQLite table
"""

import sqlite3
import os

def create_table():
    """Create a sample table in a SQLite database"""
    
    # Database name
    db_name = "sample_database.db"
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    
    # Create a cursor object
    cursor = conn.cursor()
    
    # Create a sample table
    table_name = "users"
    create_table_sql = f"""
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        age INTEGER,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );
    """
    
    cursor.execute(create_table_sql)
    
    # Commit the changes
    conn.commit()
    
    # Insert some sample data
    sample_data = [
        ("John Doe", "john@example.com", 30),
        ("Jane Smith", "jane@example.com", 25),
        ("Bob Johnson", "bob@example.com", 35)
    ]
    
    insert_sql = f"INSERT OR IGNORE INTO {table_name} (name, email, age) VALUES (?, ?, ?)"
    cursor.executemany(insert_sql, sample_data)
    
    # Commit the changes
    conn.commit()
    
    # Query the table to verify creation
    cursor.execute(f"SELECT * FROM {table_name}")
    rows = cursor.fetchall()
    
    print(f"Table '{table_name}' created successfully in '{db_name}'")
    print(f"Sample data inserted. Total records: {len(rows)}")
    
    # Print the records
    for row in rows:
        print(row)
    
    # Close the connection
    conn.close()

if __name__ == "__main__":
    print("Creating SQLite table...")
    create_table()
    print("Done!")