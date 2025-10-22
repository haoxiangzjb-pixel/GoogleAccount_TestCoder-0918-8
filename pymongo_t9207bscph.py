#!/usr/bin/env python3
"""
PyMongo script to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_collection_name():
    """Generate a random collection name"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10))

def insert_document():
    # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create a random database name
    db_name = 'test_db_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    db = client[db_name]
    
    # Create a random collection name
    collection_name = generate_random_collection_name()
    collection = db[collection_name]
    
    # Document to insert
    document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "timestamp": "2023-01-01T00:00:00Z"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    print(f"Database: {db_name}")
    print(f"Collection: {collection_name}")
    
    # Close the connection
    client.close()

if __name__ == "__main__":
    insert_document()