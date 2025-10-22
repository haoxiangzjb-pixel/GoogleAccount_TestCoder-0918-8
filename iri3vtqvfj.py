import pymongo
import random
import string

# Connect to MongoDB (assuming local installation with default port)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or connect to a database
db = client["sample_db"]

# Create or connect to a collection
collection = db["sample_collection"]

# Create a sample document to insert
document = {
    "name": "John Doe",
    "email": "john.doe@example.com",
    "age": 30,
    "city": "New York",
    "timestamp": "2023-01-01"
}

# Insert the document into the collection
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the insertion by finding the document
found_doc = collection.find_one({"_id": result.inserted_id})
print(f"Inserted document: {found_doc}")

# Close the connection
client.close()

print("Script completed successfully!")
