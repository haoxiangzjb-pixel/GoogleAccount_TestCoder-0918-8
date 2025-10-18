import pandas as pd
import random
import string
import os

def create_and_filter_dataframe():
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
    print("\n")
    
    # Filter the DataFrame (for example, people with age > 28)
    filtered_df = df[df['Age'] > 28]
    print("Filtered DataFrame (Age > 28):")
    print(filtered_df)
    print("\n")
    
    # Generate a random filename for the Python script
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Save the filtered DataFrame to a Python script with the random name
    script_content = f'''# This script was randomly generated
import pandas as pd

# Filtered DataFrame saved as a Python script
filtered_data = {filtered_df.to_dict(orient='records')}

# Convert back to DataFrame
df_from_script = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from randomly named script:")
print(df_from_script)
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Filtered DataFrame saved to randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    random_file = create_and_filter_dataframe()