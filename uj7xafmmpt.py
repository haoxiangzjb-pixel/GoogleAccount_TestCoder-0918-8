import pymongo
import random
import string

# Create a connection to MongoDB (assuming MongoDB is running locally on default port 27017)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or connect to a database
db = client["test_database"]

# Create or connect to a collection
collection = db["test_collection"]

# Generate a random document to insert
random_document = {
    "name": "Test User",
    "email": f"user_{''.join(random.choices(string.ascii_lowercase + string.digits, k=8))}@example.com}",
    "age": random.randint(18, 65),
    "created_at": "2023-01-01",
    "status": "active"
}

# Insert the document into the collection
result = collection.insert_one(random_document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the document was inserted by finding it
found_document = collection.find_one({"_id": result.inserted_id})
print(f"Inserted document: {found_document}")

# Close the connection
client.close()