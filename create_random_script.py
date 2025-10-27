#!/usr/bin/env python3
"""
Script that reads an API calling script and saves it to a randomly named .py file.
"""

import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    return f"{random_string}{extension}"

def main():
    # Read the content of the API script
    with open('/workspace/api_call_script.py', 'r', encoding='utf-8') as source_file:
        script_content = source_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    random_filepath = f"/workspace/{random_filename}"
    
    # Write the content to the new random filename
    with open(random_filepath, 'w', encoding='utf-8') as dest_file:
        dest_file.write(script_content)
    
    print(f"API script saved to randomly named file: {random_filepath}")
    
    # Verify the file was created
    if os.path.exists(random_filepath):
        print(f"File successfully created at: {random_filepath}")
        print(f"File size: {os.path.getsize(random_filepath)} bytes")

if __name__ == "__main__":
    main()