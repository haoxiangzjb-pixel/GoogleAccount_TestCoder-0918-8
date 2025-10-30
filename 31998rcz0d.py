import cv2
import numpy as np

# This is a randomly named OpenCV script

def load_and_display_image(image_path=None):
    if image_path:
        # Load an image from file
        image = cv2.imread(image_path)
        if image is None:
            print(f"Error: Could not load image from {image_path}")
            return
    else:
        # Create a sample image
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.putText(image, 'Hello OpenCV', (70, 150), 
                    cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # In a headless environment, just save the image instead of displaying
    cv2.imwrite('output_image.jpg', image)
    print("Image processed and saved as output_image.jpg")

if __name__ == "__main__":
    load_and_display_image()
