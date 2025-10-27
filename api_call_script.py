#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and save the response to a file.
"""

import requests
import json
import random
import string

def generate_random_filename(extension=".json"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}{extension}"

def call_rest_api(url):
    """Call a REST API and return the response."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while calling the API: {e}")
        return None

def save_data_to_file(data, filename):
    """Save data to a file."""
    try:
        with open(filename, 'w', encoding='utf-8') as file:
            json.dump(data, file, indent=2)
        print(f"Data successfully saved to {filename}")
    except IOError as e:
        print(f"Error occurred while saving file: {e}")

def main():
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Calling REST API: {api_url}")
    
    # Call the API
    api_response = call_rest_api(api_url)
    
    if api_response:
        print("API call successful!")
        print(f"Response: {json.dumps(api_response, indent=2)}")
        
        # Generate a random filename and save the response
        random_filename = generate_random_filename(".json")
        save_data_to_file(api_response, random_filename)
        
        print(f"API response saved to: {random_filename}")
    else:
        print("Failed to get API response")

if __name__ == "__main__":
    main()