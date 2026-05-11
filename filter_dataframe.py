import pandas as pd
import random
import string

# Create sample DataFrame
df = pd.DataFrame({
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 40, 28],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
    'Salary': [50000, 60000, 70000, 80000, 55000]
})

# Filter DataFrame where Age > 30
filtered_df = df[df['Age'] > 30]

# Generate random filename
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
filename = f"filtered_data_{random_string}.py"

# Save filtered DataFrame to randomly named .py file
with open(filename, 'w') as f:
    f.write("# Filtered DataFrame\n")
    f.write(f"filtered_data = {filtered_df.to_dict(orient='records')}\n")

print(f"Filtered DataFrame saved to {filename}")
