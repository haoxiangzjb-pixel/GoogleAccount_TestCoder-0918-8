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
    # Try to load a sample image - if it doesn't exist, we'll create a simple one
    sample_image_path = "sample_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(sample_image_path):
        # Create a simple colored image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 50]  # Blue, Green, Red
        # Add some shapes to make it more interesting
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
        cv2.imwrite(sample_image_path, sample_img)
        print(f"Created sample image: {sample_image_path}")
    
    # Load the image
    image = cv2.imread(sample_image_path)
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    print(f"Loaded image with shape: {image.shape}")
    
    # Check if we're in a GUI environment before displaying
    try:
        # Display the image
        cv2.imshow('Loaded Image', image)
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()  # Close the window
        print("Image displayed successfully")
    except cv2.error as e:
        print(f"Could not display image in this environment: {e}")
        print("Continuing with the rest of the script...")
    
    # Generate a random filename for the Python script
    random_filename = generate_random_filename()
    
    # Create the content for the new Python file
    script_content = f'''import cv2
import numpy as np

# This script was randomly generated

def main():
    # Load and display image
    image = cv2.imread('{sample_image_path}')
    
    if image is not None:
        print("Image loaded successfully with shape:", image.shape)
        
        # Display the image
        cv2.imshow('Randomly Saved Image', image)
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        
        # Save the image with a new name
        output_name = "processed_" + '{sample_image_path}'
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
    print("Script content:")
    print(script_content)

if __name__ == "__main__":
    main()