import cv2
import numpy as np

# This script was randomly generated

def main():
    # Load image
    image = cv2.imread('sample_image.jpg')
    
    if image is not None:
        print("Image loaded successfully with shape:", image.shape)
        
        # Save the image with a new name
        output_name = "processed_sample_image.jpg"
        cv2.imwrite(output_name, image)
        print(f"Image saved as: {output_name}")
    else:
        print("Could not load image")

if __name__ == "__main__":
    main()
