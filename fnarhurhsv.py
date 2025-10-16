import cv2
import numpy as np

# Load an image (replace 'your_image.jpg' with your actual image path)
# image = cv2.imread('your_image.jpg')

# For this example, we'll create a sample image
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 100, 50]  # Blue tinted image
cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)

# Save the image (with a new name)
cv2.imwrite('processed_image.png', image)
print("Image saved as processed_image.png")
