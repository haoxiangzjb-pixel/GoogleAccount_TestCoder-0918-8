import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)

# Filter the DataFrame (e.g., people with age less than 30)
filtered_df = df[df['Age'] < 30]

print("\nFiltered DataFrame (Age < 30):")
print(filtered_df)

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save the filtered DataFrame to the randomly named .py file
with open(random_filename, 'w') as file:
    file.write("# Filtered DataFrame saved to this file\n")
    file.write("import pandas as pd\n\n")
    file.write("# Data as a dictionary\n")
    file.write(f"filtered_data = {filtered_df.to_dict(orient='list')}\n\n")
    file.write("# Convert to DataFrame\n")
    file.write("filtered_df = pd.DataFrame(filtered_data)\n\n")
    file.write("print('Filtered DataFrame:')\n")
    file.write("print(filtered_df)\n")

print(f"\nFiltered DataFrame saved to {random_filename}")