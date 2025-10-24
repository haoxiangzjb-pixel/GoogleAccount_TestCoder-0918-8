#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql
import os
from typing import Optional


def connect_to_postgres(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "password",
    port: int = 5432
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host: Database host address
        database: Database name
        user: Database username
        password: Database password
        port: Database port number
    
    Returns:
        Connection object if successful, None otherwise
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
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None


def test_connection(connection: psycopg2.extensions.connection) -> bool:
    """
    Test the database connection by executing a simple query
    
    Args:
        connection: Active PostgreSQL connection
    
    Returns:
        True if test query succeeds, False otherwise
    """
    try:
        cursor = connection.cursor()
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        cursor.close()
        return True
        
    except psycopg2.Error as e:
        print(f"Error executing test query: {e}")
        return False


def main():
    """Main function to demonstrate PostgreSQL connection"""
    print("Attempting to connect to PostgreSQL...")
    
    # You can set environment variables for security
    host = os.getenv("POSTGRES_HOST", "localhost")
    database = os.getenv("POSTGRES_DB", "postgres")
    user = os.getenv("POSTGRES_USER", "postgres")
    password = os.getenv("POSTGRES_PASSWORD", "password")
    port = int(os.getenv("POSTGRES_PORT", "5432"))
    
    # Connect to PostgreSQL
    conn = connect_to_postgres(host, database, user, password, port)
    
    if conn:
        # Test the connection
        if test_connection(conn):
            print("Connection test successful!")
        else:
            print("Connection test failed!")
        
        # Close the connection
        conn.close()
        print("Connection closed.")
    else:
        print("Failed to establish connection.")


if __name__ == "__main__":
    main()