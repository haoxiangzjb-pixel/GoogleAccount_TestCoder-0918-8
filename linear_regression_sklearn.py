import numpy as np
from sklearn.linear_model import LinearRegression
from sklearn.metrics import mean_squared_error, mean_absolute_error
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

# Build the model using scikit-learn
model = LinearRegression()

# Train the model
print("Training the model...")
model.fit(X_train, y_train.ravel())

# Make predictions
y_pred = model.predict(X_test)

# Evaluate the model
mse = mean_squared_error(y_test, y_pred)
mae = mean_absolute_error(y_test, y_pred)
print(f"Mean Squared Error: {mse}")
print(f"Mean Absolute Error: {mae}")

# Make a prediction
sample_prediction = model.predict(X_test[:5])
print(f"Sample predictions: {sample_prediction}")
print(f"Actual values: {y_test[:5].flatten()}")

# Print model parameters (slope and intercept)
print(f"Slope: {model.coef_[0]}")
print(f"Intercept: {model.intercept_}")

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + '.py'
print(f"Random filename generated: {random_filename}")

print("\nModel Summary:")
print(f"Linear Regression with slope: {model.coef_[0]:.4f} and intercept: {model.intercept_:.4f}")