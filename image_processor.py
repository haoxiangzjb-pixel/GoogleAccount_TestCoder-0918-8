import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

def load_display_save_image(image_path):
    """
    Load an image, display it (in GUI environments), and save this script with a random name.
    
    Args:
        image_path (str): Path to the image to load and display
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Successfully loaded image with shape: {image.shape}")
    
    # Check if we're in a headless environment before attempting to display
    import os
    if os.environ.get('DISPLAY'):
        # Try to display the image (only in environments with GUI support)
        try:
            cv2.imshow('Loaded Image', image)
            print("Displaying image. Press any key to continue...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the window
        except cv2.error as e:
            print(f"Could not display image (headless environment): {e}")
            print("Image loaded successfully but not displayed due to GUI limitations.")
    else:
        print("Headless environment detected - skipping image display")
        print("Image loaded successfully but not displayed due to lack of GUI support.")
    
    # Generate a random filename for this script
    random_filename = generate_random_filename('.py')
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Save the script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    # For demonstration, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a simple test image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple colored image
        test_image = np.zeros((300, 300, 3), dtype=np.uint8)
        test_image[:] = [255, 100, 50]  # Blue, Green, Red
        # Add some text
        cv2.putText(test_image, 'Test Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(test_image_path, test_image)
        print(f"Created test image: {test_image_path}")
    
    # Load, display, and save script with random name
    load_display_save_image(test_image_path)