import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import random
import string

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_name}.py"

# Create a simple Keras model with one dense layer
model = keras.Sequential([
    layers.Input(shape=(784,)),  # Define the input shape using Input layer
    layers.Dense(10, activation='relu')  # 10 neurons with ReLU activation
])

# Print model summary
model.summary()

# Save the model code to the randomly named file
model_code = '''import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Keras model with one dense layer
model = keras.Sequential([
    layers.Input(shape=(784,)),  # Define the input shape using Input layer
    layers.Dense(10, activation='relu')  # 10 neurons with ReLU activation
])

# Print model summary
model.summary()
'''

with open(filename, 'w') as f:
    f.write(model_code)

print(f"Keras model saved to {filename}")