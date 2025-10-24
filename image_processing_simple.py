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
    # Create a sample image
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 50]  # Blue, Green, Red
    # Add some shapes to make it more interesting
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
    cv2.imwrite("sample_image.jpg", sample_img)
    print("Created sample image: sample_image.jpg")
    
    # Load the image
    image = cv2.imread("sample_image.jpg")
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    print(f"Loaded image with shape: {image.shape}")
    
    # Since we can't display in this environment, we'll skip the display part
    print("Skipping image display (no GUI environment available)")
    
    # Generate a random filename for the Python script
    random_filename = generate_random_filename()
    
    # Create the content for the new Python file
    script_content = f'''import cv2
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
        print(f"Image saved as: {{output_name}}")
    else:
        print("Could not load image")

if __name__ == "__main__":
    main()
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved with random name: {random_filename}")
    print("\\nScript content:")
    print(script_content)

if __name__ == "__main__":
    main()