#!/usr/bin/env python3
"""
Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string
from datetime import datetime


def generate_random_document():
    """Generate a random document to insert into MongoDB"""
    return {
        "name": "Sample Document",
        "value": random.randint(1, 100),
        "description": "This is a randomly generated document",
        "timestamp": datetime.now(),
        "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10)),
        "category": random.choice(["A", "B", "C", "D"])
    }


def main():
    # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
    try:
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create or access database
        db = client['sample_database']
        
        # Create or access collection
        collection = db['sample_collection']
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted successfully with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")
        print("Make sure MongoDB is running on your system")


if __name__ == "__main__":
    main()