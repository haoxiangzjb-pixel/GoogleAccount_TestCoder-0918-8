#!/usr/bin/env python3
"""
Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_document():
    """Generate a random document to insert"""
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    document = {
        "name": f"RandomDocument_{random_id}",
        "value": random.randint(1, 100),
        "description": f"This is a randomly generated document with ID: {random_id}",
        "timestamp": "2025-10-18T10:00:00Z"
    }
    return document

def main():
    # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
    try:
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/access database and collection
        db = client['test_database']
        collection = db['test_collection']
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close the connection
        client.close()
        print("Connection closed.")
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    main()