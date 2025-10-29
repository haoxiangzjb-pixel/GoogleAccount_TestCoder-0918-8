import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np
import random
import string

# Generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Set random seed for consistency
tf.random.set_seed(42)

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,))  # Example: 784 input features, 10 neurons
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Print model summary
model.summary()

# Save model code to a randomly named file
random_filename = generate_random_filename()

# Write the model creation code to the random file
with open(random_filename, 'w') as f:
    f.write('''import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Set random seed for consistency
tf.random.set_seed(42)

# Model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation=''relu'', input_shape=(784,))
])

# Compile the model
model.compile(optimizer=''adam'',
              loss=''sparse_categorical_crossentropy'',
              metrics=[''accuracy''])

print("Model with one dense layer created successfully!")
''')

print(f"Keras model with one dense layer saved to: {random_filename}")