import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n" + "="*50 + "\n")

# Filter the DataFrame - for example, people with age less than 30
filtered_df = df[df['Age'] < 30]

print("Filtered DataFrame (Age < 30):")
print(filtered_df)
print("\n" + "="*50 + "\n")

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Create content for the new .py file with the filtered DataFrame
file_content = f'''# This file was generated with a filtered DataFrame
import pandas as pd

# Filtered DataFrame (Age < 30)
data = {filtered_df.to_dict('records')}

filtered_df = pd.DataFrame(data)

print("Filtered DataFrame saved in this file:")
print(filtered_df)
'''

# Write the filtered DataFrame to a randomly named .py file
with open(random_filename, 'w') as f:
    f.write(file_content)

print(f"Filtered DataFrame saved to '{random_filename}' successfully!")
print(f"The file contains the filtered data where Age < 30")