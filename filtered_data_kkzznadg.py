# Filtered DataFrame saved to this file

import pandas as pd

# Data for the filtered DataFrame
filtered_data = {'Name': {1: 'Bob', 2: 'Charlie', 5: 'Frank', 6: 'Grace'}, 'Age': {1: 30, 2: 35, 5: 40, 6: 33}, 'City': {1: 'London', 2: 'Paris', 5: 'Berlin', 6: 'Rome'}, 'Salary': {1: 60000, 2: 70000, 5: 80000, 6: 65000}}

# Convert to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(df_filtered)
