import pandas as pd
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def create_filtering_script():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 22, 40, 33, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
        'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
    }

    df = pd.DataFrame(data)

    # Filter the DataFrame (e.g., people with age less than 30)
    filtered_df = df[df['Age'] < 30]

    print("Original DataFrame:")
    print(df)
    print("\nFiltered DataFrame (Age < 30):")
    print(filtered_df)

    # Save the filtered DataFrame to a CSV file
    filtered_df.to_csv('filtered_data.csv', index=False)
    print("\nFiltered DataFrame saved to 'filtered_data.csv'")
    
    return df, filtered_df

def save_script_to_random_file():
    # Get the current script content
    script_content = '''import pandas as pd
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

# Filter the DataFrame (e.g., people with age less than 30)
filtered_df = df[df['Age'] < 30]

print("Original DataFrame:")
print(df)
print("\\nFiltered DataFrame (Age < 30):")
print(filtered_df)

# Save the filtered DataFrame to a CSV file
filtered_df.to_csv('filtered_data.csv', index=False)
print("\\nFiltered DataFrame saved to \\'filtered_data.csv\\'")
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Create and run the filtering
    create_filtering_script()
    
    # Save the script to a randomly named file
    random_file = save_script_to_random_file()
    print(f"Randomly named .py file created: {random_file}")