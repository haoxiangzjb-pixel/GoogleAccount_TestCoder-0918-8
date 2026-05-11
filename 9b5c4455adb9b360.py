#!/usr/bin/env python3
"""Script to create a SQLite table."""

import sqlite3

def create_table():
    """Create a SQLite database and a sample table."""
    conn = sqlite3.connect('example.db')
    cursor = conn.cursor()
    
    # Create a sample table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    conn.commit()
    conn.close()
    print("Table 'users' created successfully in 'example.db'")

if __name__ == '__main__':
    create_table()
