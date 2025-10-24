import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Keras model with one dense layer
model = keras.Sequential([
    layers.Input(shape=(784,)),  # Define the input shape using Input layer
    layers.Dense(10, activation='relu')  # 10 neurons with ReLU activation
])

# Print model summary
model.summary()
