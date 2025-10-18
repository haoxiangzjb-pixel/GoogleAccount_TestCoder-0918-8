import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image (replace 'sample_image.jpg' with your image path)
    # For this example, I'll create a simple test image instead of loading one
    # since we don't know what images are available in the workspace
    
    # Create a simple test image
    test_image = np.zeros((300, 300, 3), dtype=np.uint8)
    test_image[:] = [255, 100, 100]  # Blue color background
    cv2.rectangle(test_image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
    cv2.putText(test_image, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    print("Created test image...")
    
    # Skip display in headless environments
    print("Image created but not displayed (running in headless environment)")
    
    # Save the original script to a randomly named .py file
    random_filename = generate_random_filename()
    print(f"Saving script to randomly named file: {random_filename}")
    
    # Get the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as {random_filename}")

if __name__ == "__main__":
    main()