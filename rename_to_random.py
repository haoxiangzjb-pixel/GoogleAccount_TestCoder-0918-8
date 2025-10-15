import os
import random
import string
import shutil

# Generate a random filename with .vba extension
def generate_random_filename():
    # Generate a random string of 10 characters
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.vba"

# Original file path
original_file = "format_excel_macro.vba"
new_filename = generate_random_filename()

# Copy the file with the new random name
shutil.copy2(original_file, new_filename)

print(f"VBA macro saved to: {new_filename}")