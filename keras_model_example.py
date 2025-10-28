import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Input(shape=(10,)),  # Input layer specifying the shape
    layers.Dense(64, activation='relu'),  # One dense layer with 64 units
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Display model summary
model.summary()

print("Model created successfully with one dense layer!")