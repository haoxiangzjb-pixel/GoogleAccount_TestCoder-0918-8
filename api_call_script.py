#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API.
This script will be saved with a random filename.
"""

import requests
import json
import random
import string
import os


def call_rest_api(url):
    """
    Calls a REST API and returns the response data
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while calling the API: {e}")
        return None


def generate_random_filename(extension=".py"):
    """
    Generates a random filename with the given extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"


def save_script_with_random_name(original_script_path):
    """
    Reads the original script and saves it with a random name
    """
    random_filename = generate_random_filename()
    
    with open(original_script_path, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved with random filename: {random_filename}")
    return random_filename


if __name__ == "__main__":
    # Example API call (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print("Calling REST API...")
    data = call_rest_api(api_url)
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        # Save this script with a random name
        original_path = __file__
        random_file = save_script_with_random_name(original_path)
        print(f"Current script has been saved with the random name: {random_file}")
    else:
        print("Failed to retrieve data from the API")