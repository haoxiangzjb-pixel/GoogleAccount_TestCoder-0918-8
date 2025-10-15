import random
import string
from selenium import webdriver
from selenium.webdriver.firefox.service import Service
from webdriver_manager.firefox import GeckoDriverManager

# Set up the Firefox driver
driver = webdriver.Firefox(service=Service(GeckoDriverManager().install()))

try:
    # Open Google
    driver.get("https://www.google.com")

    # Generate a random filename
    random_filename = "test_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"

    # Save the current script to the random filename
    with open(random_filename, 'w') as f:
        f.write('''from selenium import webdriver
from selenium.webdriver.firefox.service import Service
from webdriver_manager.firefox import GeckoDriverManager

driver = webdriver.Firefox(service=Service(GeckoDriverManager().install()))
try:
    driver.get("https://www.google.com")
    # Add your assertions or interactions here
finally:
    driver.quit()
''')

    print(f"Selenium test saved to {random_filename}")

finally:
    # Close the browser
    driver.quit()
