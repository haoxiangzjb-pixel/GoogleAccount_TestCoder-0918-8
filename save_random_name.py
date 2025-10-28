import os
import random
import string

def save_script_to_random_file():
    """
    Reads the API calling script and saves it to a randomly named .py file
    """
    # Content of the API calling script
    script_content = '''import requests
import json

def call_api_and_save():
    """
    Calls a REST API and prints the response.
    This example uses JSONPlaceholder API which is a free testing API.
    """
    try:
        # Using JSONPlaceholder as an example REST API
        url = "https://jsonplaceholder.typicode.com/posts/1"
        
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            # Parse the JSON response
            data = response.json()
            
            # Print the response data
            print("API Response:")
            print(json.dumps(data, indent=2))
            
            # You can save the data to a file if needed
            with open("api_response.json", "w") as file:
                json.dump(data, file, indent=2)
                
            print("\\nResponse saved to api_response.json")
        else:
            print(f"Error: Received status code {response.status_code}")
    
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the request: {e}")
    except json.JSONDecodeError as e:
        print(f"An error occurred while parsing JSON: {e}")

if __name__ == "__main__":
    call_api_and_save()
'''

    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Save the script to the randomly named file
    with open(random_name, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to: {random_name}")
    return random_name

if __name__ == "__main__":
    save_script_to_random_file()