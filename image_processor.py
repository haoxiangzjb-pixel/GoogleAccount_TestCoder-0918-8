import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it (or just process it in headless mode), and save this script with a random name.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Check if we're in a headless environment by checking for display
    import os
    display = os.environ.get('DISPLAY')
    
    if display:
        # Try to display the image, but handle headless environments
        try:
            cv2.imshow('Loaded Image', img)
            print("Displaying image. Press any key to close the window...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the window
        except cv2.error as e:
            print(f"Could not display image: {e}")
            print("Image loaded successfully but not displayed")
    else:
        print("Headless environment detected - skipping image display")
        print("Image loaded successfully but not displayed (no display available)")
    
    print(f"Image from {image_path} was loaded successfully!")
    
    # Create the OpenCV script content
    script_content = '''import cv2
import numpy as np

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save it.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    print("Displaying image. Press any key to close the window...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window
    
    print(f"Image from {image_path} was loaded and displayed successfully!")

if __name__ == "__main__":
    # Example usage
    image_path = "example.jpg"  # Replace with your image path
    load_and_display_image(image_path)
'''
    
    # Generate a random filename for the script
    random_script_name = generate_random_filename()
    
    # Save the script with the random name
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_script_name}")
    return random_script_name

if __name__ == "__main__":
    # Example usage - load and display the example image
    image_path = "example.jpg"  # This is our generated example image
    print(f"Loading and displaying image from: {image_path}")
    load_and_display_image(image_path)