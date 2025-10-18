import cv2
import numpy as np
import random
import string

def load_and_display_image(image_path):
    """
    Load an image, display it if possible, and save it with a randomly generated filename.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Check for display availability by checking environment variables
    import os
    display_available = os.environ.get('DISPLAY') is not None
    
    if display_available:
        try:
            # Try to create a window to check if GUI is available
            cv2.imshow('Test', img)
            cv2.waitKey(1)
            cv2.destroyWindow('Test')
            
            # If we get here, display is available
            cv2.imshow('Loaded Image', img)
            print("Displaying image. Press any key to continue...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the display window
        except cv2.error:
            print("Display not available (headless environment). Skipping image display.")
            print("Image loaded successfully but not displayed.")
    else:
        print("Display not available (headless environment). Skipping image display.")
        print("Image loaded successfully but not displayed.")
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename += '.jpg'  # Add the appropriate extension
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print(f"Failed to save image as {random_filename}")

# Example usage
if __name__ == "__main__":
    load_and_display_image('sample_image.jpg')