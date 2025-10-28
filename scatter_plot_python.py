import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate sample data
x = np.random.randn(100)
y = 2 * x + np.random.randn(100, ) * 0.5

# Generate a random filename
random_name = "scatter_plot_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".png"

# Create the scatter plot
plt.figure(figsize=(10, 6))
plt.scatter(x, y, alpha=0.7, color='blue')
plt.plot(np.unique(x), np.poly1d(np.polyfit(x, y, 1))(np.unique(x)), color='red')  # regression line
plt.title('Scatter Plot')
plt.xlabel('X values')
plt.ylabel('Y values')
plt.grid(True, alpha=0.3)
plt.savefig(random_name, dpi=300, bbox_inches='tight')
plt.close()

print(f"Scatter plot saved as: {random_name}")