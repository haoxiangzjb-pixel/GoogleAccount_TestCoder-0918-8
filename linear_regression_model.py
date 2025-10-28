import tensorflow as tf
import numpy as np
import random
import string

# Generate a random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Create sample data for linear regression
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Build a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error', metrics=['mae'])

# Train the model
print("Training the model...")
model.fit(X, y, epochs=50, verbose=0)

# Print model summary
print("Model Summary:")
model.summary()

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"Final loss: {loss}, Final MAE: {mae}")

# Save the model weights (not the full script) to a file
model.save_weights('linear_regression_weights.h5')
print("Model weights saved to 'linear_regression_weights.h5'")

# Generate a random filename and save this script with that name
random_filename = generate_random_filename()
print(f"Script would be saved with the random name: {random_filename}")