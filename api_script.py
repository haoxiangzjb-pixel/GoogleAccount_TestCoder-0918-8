import requests
import json
import random
import string

def call_rest_api():
    """
    Calls a REST API and prints the response
    """
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        
        # Print the response data
        print("Status Code:", response.status_code)
        print("Response Data:", json.dumps(response.json(), indent=2))
        
        return response.json()
    
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def generate_random_filename():
    """
    Generates a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Call the API
    api_data = call_rest_api()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving this script to: {random_filename}")
    
    # Read the current script
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as output_file:
        output_file.write(script_content)
    
    print(f"Script successfully saved to {random_filename}")