import random
import string

# Generate a random filename
random_filename = "selenium_test_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"

# Content for the new test file
test_content = '''from selenium import webdriver
from selenium.webdriver.firefox.service import Service
from webdriver_manager.firefox import GeckoDriverManager

driver = webdriver.Firefox(service=Service(GeckoDriverManager().install()))
try:
    driver.get("https://www.google.com")
    # Add your assertions or interactions here
finally:
    driver.quit()
'''

# Write the content to the random filename
with open(random_filename, 'w') as f:
    f.write(test_content)

print(f"Selenium test saved to {random_filename}")