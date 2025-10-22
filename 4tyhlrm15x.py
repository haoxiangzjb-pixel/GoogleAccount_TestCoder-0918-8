import cv2
import numpy as np
import random
import string

# Load image (skip display since no GUI available in environment)
image = cv2.imread('test_image.jpg')
if image is not None:
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Save the original image to a new file with random name
    random_img_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    cv2.imwrite(random_img_filename, image)
    print(f"Image saved as: {random_img_filename}")
else:
    print("Could not load image")
