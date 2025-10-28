import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and display the response
    """
    # Using JSONPlaceholder as a sample API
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

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    api_data = call_rest_api()
    
    if api_data:
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving script to: {random_filename}")
        
        # Read the current script content
        with open(__file__, 'r') as f:
            script_content = f.read()
        
        # Write the script content to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script successfully saved to {random_filename}")