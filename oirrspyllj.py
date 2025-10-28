import tensorflow as tf
import numpy as np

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

# Save the model
model.save('linear_regression_model.h5')
print("Model saved to 'linear_regression_model.h5'")
