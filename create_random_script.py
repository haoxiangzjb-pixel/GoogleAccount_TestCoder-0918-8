import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_pymongo_script():
    """Create the PyMongo script content"""
    script_content = '''import pymongo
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
'''
    return script_content

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the PyMongo script content
    script_content = create_pymongo_script()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"PyMongo script saved to: {random_filename}")
    print("Script content:")
    print(script_content)

if __name__ == "__main__":
    main()