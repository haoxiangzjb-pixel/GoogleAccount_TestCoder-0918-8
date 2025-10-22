import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame - select people older than 28
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save the filtered DataFrame to the randomly named file
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this randomly named file\n")
    f.write(f"# Filtered data where Age > 28\n\n")
    f.write("import pandas as pd\n\n")
    f.write("filtered_data = ")
    f.write(str(filtered_df.to_dict()))
    f.write("\n")

print(f"\nFiltered DataFrame saved to: {random_filename}")