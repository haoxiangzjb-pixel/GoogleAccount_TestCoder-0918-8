# Python script to create a scatter plot and save it with a random filename

import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate sample data
np.random.seed(123)  # For reproducible random numbers
x = np.random.normal(50, 15, 100)
y = 2 * x + np.random.normal(0, 10, 100)  # Linear relationship with some noise

# Create a random filename
random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
plot_filename = f"scatter_plot_{random_string}.png"

# Create the scatter plot
plt.figure(figsize=(8, 6))
plt.scatter(x, y, color='blue', alpha=0.7, s=50)
plt.title('Scatter Plot')
plt.xlabel('X Variable')
plt.ylabel('Y Variable')
plt.grid(True, alpha=0.3)

# Save the plot with the random filename
plt.savefig(plot_filename, dpi=300, bbox_inches='tight')
plt.close()

print(f"Scatter plot saved as: {plot_filename}")