import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create a sample image if no image exists
    sample_image_path = "sample_image.jpg"
    if not os.path.exists(sample_image_path):
        # Create a sample image with OpenCV
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(sample_img, 'Sample', (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
        cv2.imwrite(sample_image_path, sample_img)
        print(f"Created sample image: {sample_image_path}")

    # Load an image
    image_path = sample_image_path
    image = cv2.imread(image_path)

    # Check if image is loaded successfully
    if image is None:
        print("Error: Could not load image. Please check the file path.")
        return

    print(f"Image loaded successfully with shape: {image.shape}")

    # Check if running in a headless environment before attempting to display
    if os.getenv('DISPLAY'):
        # Display the image only if running in an environment with GUI support
        try:
            cv2.imshow('Loaded Image', image)
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the window
            print("Image displayed successfully")
        except cv2.error as e:
            print(f"Could not display image: {e}")
    else:
        print("Running in headless environment, skipping image display")

    # Generate a random filename for saving
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save image.")

if __name__ == "__main__":
    main()