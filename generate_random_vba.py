import os
import random
import string

def generate_random_filename(ext=".vba", length=10):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=length))
    return f"{random_name}{ext}"

def copy_vba_macro():
    """Copy the VBA macro to a randomly named file."""
    # Read the original VBA macro
    with open("format_excel_macro.vba", "r") as original_file:
        vba_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the content to the new random filename
    with open(random_filename, "w") as new_file:
        new_file.write(vba_content)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    copy_vba_macro()