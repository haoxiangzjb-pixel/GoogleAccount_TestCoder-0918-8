#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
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
        user: Username
        password: Password
    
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
        print(f"Error while connecting to MySQL: {e}")
        return None
    
    return connection


def execute_select_query(connection: mysql.connector.connection.MySQLConnection, query: str) -> List[Tuple]:
    """
    Execute a SELECT query and return the results.
    
    Args:
        connection: MySQL connection object
        query: SQL SELECT query string
    
    Returns:
        List of tuples containing query results
    """
    cursor = connection.cursor()
    try:
        cursor.execute(query)
        records = cursor.fetchall()
        return records
    except Error as e:
        print(f"Error executing query: {e}")
        return []
    finally:
        cursor.close()


def print_results(results: List[Tuple], query: str) -> None:
    """
    Print the query results in a formatted way.
    
    Args:
        results: List of tuples containing query results
        query: Original query string
    """
    print(f"\nResults for query: {query}")
    print("-" * 50)
    
    if not results:
        print("No records found.")
        return
    
    for row in results:
        print(row)


def main():
    """
    Main function to connect to MySQL and execute a SELECT query.
    """
    # Database connection parameters - these can be set via environment variables
    db_config = {
        'host': os.getenv('MYSQL_HOST', 'localhost'),
        'database': os.getenv('MYSQL_DATABASE', 'testdb'),
        'user': os.getenv('MYSQL_USER', 'root'),
        'password': os.getenv('MYSQL_PASSWORD', '')
    }
    
    # Connect to MySQL
    connection = connect_to_mysql(**db_config)
    
    if connection:
        try:
            # Example SELECT query - you can modify this as needed
            select_query = "SELECT * FROM information_schema.tables LIMIT 10;"
            
            # Execute the SELECT query
            results = execute_select_query(connection, select_query)
            
            # Print the results
            print_results(results, select_query)
            
        except Exception as e:
            print(f"An error occurred: {e}")
            
        finally:
            # Close the database connection
            if connection.is_connected():
                connection.close()
                print("\nMySQL connection is closed.")


if __name__ == "__main__":
    main()