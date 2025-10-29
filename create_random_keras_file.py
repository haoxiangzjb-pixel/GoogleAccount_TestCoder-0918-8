import random
import string

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
random_filename = f"{random_name}.py"

# Content for the random file
keras_content = '''import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

print("Keras model with one dense layer created successfully!")
'''

# Write the content to the random file
with open(random_filename, 'w') as f:
    f.write(keras_content)

print(f"Keras model code saved to: {random_filename}")