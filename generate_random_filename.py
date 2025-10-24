import uuid
import os

# Generate a random UUID for the filename
random_filename = str(uuid.uuid4()) + '.xml'

# Source file path
source_file = '/workspace/student_info.xml'

# Destination file path with random name
destination_file = os.path.join('/workspace', random_filename)

# Copy the content from source to destination
with open(source_file, 'r', encoding='utf-8') as src:
    content = src.read()

with open(destination_file, 'w', encoding='utf-8') as dest:
    dest.write(content)

print(f"XML file saved with random name: {destination_file}")