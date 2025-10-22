import cv2
import numpy as np
import random
import string

def load_and_display_image(image_path):
    """
    Load an image from the given path, display it, and save it to a randomly named .py file.
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Skip displaying the image since there's no GUI available in this environment
    print("Image loaded (skipping display since no GUI available in environment)")
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Create a new Python script with the same functionality but save the image as well
    script_content = f'''import cv2
import numpy as np
import random
import string

# Load image (skip display since no GUI available in environment)
image = cv2.imread('{image_path}')
if image is not None:
    print(f"Image loaded successfully with shape: {{image.shape}}")
    
    # Save the original image to a new file with random name
    random_img_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    cv2.imwrite(random_img_filename, image)
    print(f"Image saved as: {{random_img_filename}}")
else:
    print("Could not load image")
'''
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"New Python script saved as: {random_filename}")

if __name__ == "__main__":
    # Use the test image we created
    load_and_display_image('test_image.jpg')