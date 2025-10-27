import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate some sample data
np.random.seed(42)  # for reproducible random results
x = np.random.normal(50, 15, 100)
y = 2 * x + np.random.normal(0, 10, 100)  # y is roughly 2 times x plus some noise

# Create a random filename
random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
plot_filename = f"scatter_plot_{random_string}.png"

# Create the scatter plot
plt.figure(figsize=(10, 8))
plt.scatter(x, y, alpha=0.6, color='blue')
plt.title('Scatter Plot')
plt.xlabel('X Values')
plt.ylabel('Y Values')

# Add a regression line
z = np.polyfit(x, y, 1)
p = np.poly1d(z)
plt.plot(x, p(x), "r--", linewidth=2)

# Save the plot
plt.savefig(plot_filename)
plt.close()

print(f"Scatter plot saved as: {plot_filename}")