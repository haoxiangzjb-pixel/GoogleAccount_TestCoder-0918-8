import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'age': [25, 30, 35, 40, 28],
    'city': ['New York', 'Los Angeles', 'Chicago', 'Houston', 'Phoenix'],
    'salary': [50000, 60000, 75000, 90000, 55000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print()

# Filter the DataFrame: age > 28 and salary > 55000
filtered_df = df[(df['age'] > 28) & (df['salary'] > 55000)]

print("Filtered DataFrame (age > 28 AND salary > 55000):")
print(filtered_df)
print()

# Generate a random filename for the .py file
random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
output_filename = f"random_data_{random_suffix}.py"

# Save the filtered DataFrame to the random .py file
with open(output_filename, 'w') as f:
    f.write("# Auto-generated Python file with filtered DataFrame\n")
    f.write("import pandas as pd\n\n")
    f.write("filtered_data = {\n")
    
    # Write column names
    columns = list(filtered_df.columns)
    f.write(f"    'columns': {columns},\n")
    
    # Write data row by row
    f.write("    'data': [\n")
    for idx, row in filtered_df.iterrows():
        row_data = [f"'{val}'" if isinstance(val, str) else str(val) for val in row.values]
        f.write(f"        [{', '.join(row_data)}],\n")
    f.write("    ]\n")
    f.write("}\n\n")
    f.write("df_filtered = pd.DataFrame(filtered_data['data'], columns=filtered_data['columns'])\n")
    f.write("\nprint('Filtered DataFrame loaded from random file:')\n")
    f.write("print(df_filtered)\n")

print(f"Filtered DataFrame saved to: {output_filename}")

# Read and display the generated file content
print(f"\nContents of {output_filename}:")
print("-" * 50)
with open(output_filename, 'r') as f:
    print(f.read())
