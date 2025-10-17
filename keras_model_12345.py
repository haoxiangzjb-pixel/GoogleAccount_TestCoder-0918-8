import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(8,))  # Input shape of 8, 10 neurons in the dense layer
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Print model summary
model.summary()

# Example of how to use the model
import numpy as np
# Generate dummy data for demonstration
x_train = np.random.random((100, 8))
y_train = np.random.randint(0, 10, (100,))

# Train the model for a few epochs
# model.fit(x_train, y_train, epochs=5, batch_size=32)

print("Model created successfully!")