import pandas as pd
import random
import string

# Create a sample DataFrame for demonstration
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}
df = pd.DataFrame(data)

# Filter the DataFrame - for example, people older than 29
filtered_df = df[df['Age'] > 29]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 29):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Write the filtered DataFrame to the randomly named file
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n")
    f.write("import pandas as pd\n\n")
    # Convert DataFrame to a format that can be reconstructed in Python
    f.write("data = ")
    f.write(filtered_df.to_dict('records').__repr__())
    f.write("\nfiltered_data = pd.DataFrame(data)\n\n")
    f.write("print('Filtered DataFrame:')\nprint(filtered_data)\n")

print(f"\nFiltered DataFrame has been saved to {random_filename}")