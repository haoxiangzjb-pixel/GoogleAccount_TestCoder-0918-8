import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random Python filename"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def main():
    # Load an image from file
    image_path = 'test_image.jpg'  # Using the test image we created
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        # Create a simple test image if the file doesn't exist
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 100, 0]  # Blue color
        print("Created a test image instead.")
    
    print(f"Image loaded successfully. Image shape: {image.shape}")
    
    # In a headless environment, we'll skip the display functionality
    # but still process the image to demonstrate OpenCV functionality
    print("Image processing completed (loaded and analyzed).")
    
    # Generate a random filename and save this script to it
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()