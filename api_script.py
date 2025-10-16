#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API
"""

import requests
import json
import random
import string

def call_api_and_save():
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(api_url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        # Generate a random filename
        random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
        
        # Save the API response data to the randomly named file
        with open(random_filename, 'w') as file:
            file.write("# API Response Data\n")
            file.write(f"# Saved from {api_url}\n\n")
            file.write("api_data = ")
            file.write(json.dumps(data, indent=2))
        
        print(f"API data saved to {random_filename}")
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    call_api_and_save()