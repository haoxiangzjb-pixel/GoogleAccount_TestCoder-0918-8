import cv2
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
