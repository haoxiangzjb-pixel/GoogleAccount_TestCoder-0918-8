import os
import random
import string
import shutil

def generate_random_vba_filename():
    # Generate a random string for the filename
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    filename = f"FormatMacro_{random_string}.vba"
    return filename

def main():
    # Source file
    source_file = "format_macro.bas"
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    
    # Copy the source file to the new random filename
    destination_path = random_filename
    shutil.copy(source_file, destination_path)
    
    print(f"VBA macro saved to: {destination_path}")
    
    return destination_path

if __name__ == "__main__":
    main()