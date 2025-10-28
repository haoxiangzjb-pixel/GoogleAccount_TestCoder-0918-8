import requests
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
                
            print("\nResponse saved to api_response.json")
        else:
            print(f"Error: Received status code {response.status_code}")
    
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the request: {e}")
    except json.JSONDecodeError as e:
        print(f"An error occurred while parsing JSON: {e}")

if __name__ == "__main__":
    call_api_and_save()
