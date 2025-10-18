import uuid
import os
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.options import Options
from webdriver_manager.firefox import GeckoDriverManager
from selenium.webdriver.firefox.service import Service

def create_random_selenium_test():
    # Create Firefox options
    firefox_options = Options()
    firefox_options.add_argument("--headless")  # Run in headless mode so no visible browser opens
    
    # Initialize the Firefox driver with GeckoDriverManager
    service = Service(GeckoDriverManager().install())
    driver = webdriver.Firefox(service=service, options=firefox_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify that the page title contains "Google"
        assert "Google" in driver.title
        print("Successfully opened Google and verified the title!")
        
        # Create a random filename
        random_filename = f"test_google_{str(uuid.uuid4())[:8]}.py"
        
        # Create the Selenium test code as a string
        test_code = '''import time
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.options import Options
from webdriver_manager.firefox import GeckoDriverManager
from selenium.webdriver.firefox.service import Service

# Create Firefox options
firefox_options = Options()
firefox_options.add_argument("--headless")  # Run in headless mode so no visible browser opens

# Initialize the Firefox driver with GeckoDriverManager
service = Service(GeckoDriverManager().install())
driver = webdriver.Firefox(service=service, options=firefox_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Verify that the page title contains "Google"
    assert "Google" in driver.title
    print("Successfully opened Google and verified the title!")
    
    # Wait a bit to see the result
    time.sleep(2)
    
finally:
    # Close the browser
    driver.quit()
'''
        
        # Write the test code to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(test_code)
        
        print(f"Selenium test saved to: {random_filename}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    create_random_selenium_test()