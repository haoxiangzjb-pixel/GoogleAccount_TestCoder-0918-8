import pandas as pd
import random
import string
import pickle

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 52000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: People older than 28
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save the filtered DataFrame to the randomly named file in a more appropriate format
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n")
    f.write("import pandas as pd\n\n")
    # Convert DataFrame to a dictionary format that can be reconstructed
    f.write("data_dict = " + str(filtered_df.to_dict('records')) + "\n")
    f.write("filtered_df = pd.DataFrame(data_dict)\n\n")
    f.write("print('Filtered DataFrame loaded from storage:')\n")
    f.write("print(filtered_df)\n")

print(f"\nFiltered DataFrame saved to {random_filename}")

# Also save using pickle for a more robust serialization option
pickle_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.pkl'
with open(pickle_filename, 'wb') as f:
    pickle.dump(filtered_df, f)

print(f"Filtered DataFrame also saved as pickle to {pickle_filename}")