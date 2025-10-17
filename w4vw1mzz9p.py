import requests
import random
import string

def call_rest_api():
    """
    Calls a REST API and prints the response
    """
    # Example API - JSONPlaceholder (a fake REST API for testing)
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        
        print("API Response Status Code:", response.status_code)
        print("API Response JSON:")
        print(response.json())
        
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while calling the API: {e}")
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
    print(f"Saving script to randomly named file: {random_filename}")
    
    # Save this script to a file with the random name
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    with open(random_filename, 'w') as dest_file:
        dest_file.write(script_content)
    
    print(f"Script successfully saved as {random_filename}")