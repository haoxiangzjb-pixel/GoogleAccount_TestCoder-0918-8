# Filtered DataFrame saved to this file
import pandas as pd

data_dict = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Frank', 'Age': 40, 'City': 'Berlin', 'Salary': 80000}, {'Name': 'Grace', 'Age': 33, 'City': 'Madrid', 'Salary': 65000}]
filtered_df = pd.DataFrame(data_dict)

print('Filtered DataFrame loaded from storage:')
print(filtered_df)
