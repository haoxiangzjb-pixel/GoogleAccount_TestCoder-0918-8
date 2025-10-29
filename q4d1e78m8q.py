import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)
random.seed(42)

# Generate sample data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weights = 2.5
true_bias = 0.5
y = true_weights * X + true_bias + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Create and compile the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"Final loss: {loss:.4f}, Final MAE: {mae:.4f}")

# Print the learned weights
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}, Learned bias: {bias[0]:.4f}")
print(f"True weight: {true_weights:.4f}, True bias: {true_bias:.4f}")

# Make a prediction
sample_input = np.array([[1.0], [2.0], [3.0]], dtype=np.float32)
predictions = model.predict(sample_input)
print(f"Sample predictions for inputs {sample_input.flatten()}: {predictions.flatten()}")

print("Linear regression model created and trained successfully!")