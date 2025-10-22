import numpy as np
import cv2

# Create a simple test image
image = np.zeros((300, 300, 3), dtype=np.uint8)
# Add some color blocks to make it visually interesting
image[50:150, 50:150] = [255, 0, 0]  # Blue square
image[150:250, 50:150] = [0, 255, 0]  # Green square
image[50:150, 150:250] = [0, 0, 255]  # Red square
image[150:250, 150:250] = [255, 255, 0]  # Cyan square

# Save the test image
cv2.imwrite('test_image.jpg', image)
print("Test image created successfully.")