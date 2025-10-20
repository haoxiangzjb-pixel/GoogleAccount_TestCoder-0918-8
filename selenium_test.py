import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def selenium_test():
    # Set up Chrome options (optional, for headless mode)
    chrome_options = Options()
    # chrome_options.add_argument("--headless")  # Uncomment this line to run in headless mode
    
    # Initialize the Chrome driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to see the page load
        time.sleep(3)
        
        # Print the title of the page
        print(f"Page title: {driver.title}")
        
        # You can add more interactions here as needed
        
    finally:
        # Close the browser
        driver.quit()

# Create the Selenium test code as a string
selenium_code = """from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def selenium_test():
    # Set up Chrome options (optional, for headless mode)
    chrome_options = Options()
    # chrome_options.add_argument("--headless")  # Uncomment this line to run in headless mode
    
    # Initialize the Chrome driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to see the page load
        time.sleep(3)
        
        # Print the title of the page
        print(f"Page title: {driver.title}")
        
        # You can add more interactions here as needed
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    selenium_test()
"""

# Generate a random filename
random_filename = create_random_filename()

# Write the selenium code to the randomly named file
with open(random_filename, 'w') as file:
    file.write(selenium_code)

print(f"Selenium test saved to: {random_filename}")

# Run the selenium test
selenium_test()