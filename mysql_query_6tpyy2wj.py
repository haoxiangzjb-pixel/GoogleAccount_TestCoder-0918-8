#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script demonstrates how to connect to a MySQL database and execute a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
from typing import List, Tuple, Optional


def connect_to_mysql(
    host: str = "localhost",
    database: str = "testdb",
    user: str = "root",
    password: str = ""
) -> Optional[mysql.connector.connection.MySQLConnection]:
    """
    Establish a connection to the MySQL database.
    
    Args:
        host: MySQL server host
        database: Database name
        user: MySQL username
        password: MySQL password
    
    Returns:
        MySQLConnection object or None if connection fails
    """
    connection = None
    try:
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            return connection
    except Error as e:
        print(f"Error connecting to MySQL: {e}")
        return None


def execute_select_query(
    connection: mysql.connector.connection.MySQLConnection,
    query: str
) -> List[Tuple]:
    """
    Execute a SELECT query on the MySQL database.
    
    Args:
        connection: MySQL connection object
        query: SQL SELECT query string
    
    Returns:
        List of tuples containing the query results
    """
    cursor = connection.cursor()
    try:
        cursor.execute(query)
        results = cursor.fetchall()
        return results
    except Error as e:
        print(f"Error executing query: {e}")
        return []
    finally:
        cursor.close()


def print_results(results: List[Tuple], query: str) -> None:
    """
    Print the results of the SELECT query in a formatted way.
    
    Args:
        results: List of tuples containing query results
        query: The executed query string
    """
    print(f"\nResults for query: {query}")
    print("-" * 50)
    
    if not results:
        print("No results found.")
        return
    
    # For simplicity, just print all results
    for row in results:
        print(row)


def main():
    """
    Main function to demonstrate MySQL SELECT query execution.
    """
    # Configuration - you can modify these values as needed
    db_config = {
        'host': os.getenv('MYSQL_HOST', 'localhost'),
        'database': os.getenv('MYSQL_DATABASE', 'testdb'),
        'user': os.getenv('MYSQL_USER', 'root'),
        'password': os.getenv('MYSQL_PASSWORD', '')
    }
    
    # Connect to MySQL
    connection = connect_to_mysql(**db_config)
    
    if connection is None:
        print("Failed to connect to MySQL. Exiting.")
        return
    
    try:
        # Example SELECT query - modify as needed
        select_query = "SELECT * FROM users LIMIT 10;"  # Change this to match your table
        
        # Execute the SELECT query
        results = execute_select_query(connection, select_query)
        
        # Print the results
        print_results(results, select_query)
        
    finally:
        # Close the connection
        if connection.is_connected():
            connection.close()
            print("\nMySQL connection closed.")


if __name__ == "__main__":
    main()