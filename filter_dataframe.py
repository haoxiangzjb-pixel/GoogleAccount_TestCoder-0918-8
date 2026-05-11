import pandas as pd
import random
import string

# Create a sample DataFrame
df = pd.DataFrame({
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 35, 45, 30, 50],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney']
})

# Filter the DataFrame (e.g., keep rows where Age > 30)
filtered_df = df[df['Age'] > 30]

# Generate a random filename with .py extension
random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
filename = f"output_{random_suffix}.py"

# Save the filtered DataFrame as a Python script that recreates the filtered DataFrame
with open(filename, 'w') as f:
    f.write("import pandas as pd\n\n")
    f.write("# Filtered DataFrame\n")
    f.write(f"filtered_df = pd.DataFrame({filtered_df.to_dict()})\n")
    f.write("print(filtered_df)\n")

print(f"Filtered DataFrame saved to {filename}")
