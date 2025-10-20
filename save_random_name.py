import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_script_to_random_file():
    """Save the API call script to a randomly named file"""
    # The content of our API call script
    script_content = '''import requests
import json

def call_rest_api():
    """
    Function to call a REST API and print the response
    """
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    filepath = os.path.join("/workspace", random_filename)
    
    # Write the content to the randomly named file
    with open(filepath, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {filepath}")
    return filepath

if __name__ == "__main__":
    save_script_to_random_file()