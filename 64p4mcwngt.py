import pymongo
from pymongo import MongoClient

# Connect to MongoDB (assuming local installation or default connection)
# If using a remote MongoDB, update the connection string accordingly
client = MongoClient('mongodb://localhost:27017/')

# Create or connect to a database
db = client['sample_database']

# Create or connect to a collection
collection = db['sample_collection']

# Document to insert
document = {
    'name': 'John Doe',
    'email': 'john.doe@example.com',
    'age': 30,
    'city': 'New York',
    'timestamp': '2023-10-22'
}

# Insert the document into the collection
result = collection.insert_one(document)

print(f'Document inserted with ID: {result.inserted_id}')

# Verify the insertion by finding the document
found_document = collection.find_one({'_id': result.inserted_id})
print(f'Verified document: {found_document}')

# Close the connection
client.close()
