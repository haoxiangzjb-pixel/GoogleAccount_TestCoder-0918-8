import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"image_script_{timestamp}_{random_string}.py"

def main():
    # Load an image (using a placeholder - you can change this to any image path)
    # For demonstration purposes, we'll create a simple image if no image is provided
    image_path = None
    
    # If an image path is provided as command line argument, use it
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
    
    if image_path and os.path.exists(image_path):
        image = cv2.imread(image_path)
        if image is None:
            print(f"Error: Could not load image from {image_path}")
            return
    else:
        # Create a sample image if no path is provided
        print("No image provided, creating a sample image...")
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        # Draw some shapes to make it interesting
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)
        cv2.circle(image, (150, 150), 50, (255, 0, 0), -1)
        cv2.putText(image, 'Sample Image', (70, 160), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # Check for display availability before attempting to show image
    import os
    display_available = os.environ.get('DISPLAY') is not None
    
    if display_available:
        try:
            # Display the image
            cv2.imshow('Loaded Image', image)
            print("Displaying image. Press any key to continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error as e:
            print(f"Could not display image: {e}")
            print("Image processing completed without display.")
    else:
        print("Running in headless environment, skipping image display.")
        print("Image loaded/created successfully.")
    
    # Save the script to a randomly named .py file
    random_filename = generate_random_filename()
    
    # Get the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script to the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    main()