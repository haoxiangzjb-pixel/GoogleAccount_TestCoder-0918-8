import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image (since we don't know if a specific image exists)
    # In a real scenario, you would load an existing image with cv2.imread()
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue tinted image
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # Save the image to a file (since we can't display it in this environment)
    output_image_path = 'output_image.png'
    cv2.imwrite(output_image_path, sample_image)
    print(f"Image saved as {output_image_path}")
    
    # Now create the Python script that would do this
    opencv_script = '''import cv2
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
'''
    
    # Generate a random filename for the Python script
    random_script_name = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(opencv_script)
    
    print(f"OpenCV script saved to randomly named file: {random_script_name}")
    
    # Run the generated script
    print(f"Running the generated script: {random_script_name}")
    exec(open(random_script_name).read())

if __name__ == "__main__":
    main()