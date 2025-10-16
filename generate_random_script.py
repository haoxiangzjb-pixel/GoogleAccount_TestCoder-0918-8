import random
import string
import os

# Read the content of the original script
with open('/workspace/pymongo_script.py', 'r') as original_file:
    content = original_file.read()

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
random_filepath = f'/workspace/{random_filename}'

# Write the content to the new random filename
with open(random_filepath, 'w') as new_file:
    new_file.write(content)

print(f"Script saved to: {random_filepath}")