import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
    return X, y

# Generate the dataset
X_train, y_train = generate_data(1000)
X_test, y_test = generate_data(200)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error', metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=50, verbose=0)

# Evaluate the model
print("Evaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss}")
print(f"Test MAE: {test_mae}")

# Make a prediction
sample_prediction = model.predict(X_test[:5])
print(f"Sample predictions: {sample_prediction.flatten()}")
print(f"Actual values: {y_test[:5].flatten()}")

# Save the model
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.h5'
model.save(random_filename)
print(f"Model saved as {random_filename}")

# Print model summary
print("\nModel Summary:")
model.summary()