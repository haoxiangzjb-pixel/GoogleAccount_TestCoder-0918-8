# Auto-generated Python file with filtered DataFrame
import pandas as pd

filtered_data = {
    'columns': ['name', 'age', 'city', 'salary'],
    'data': [
        ['Bob', 30, 'Los Angeles', 60000],
        ['Charlie', 35, 'Chicago', 75000],
        ['David', 40, 'Houston', 90000],
    ]
}

df_filtered = pd.DataFrame(filtered_data['data'], columns=filtered_data['columns'])

print('Filtered DataFrame loaded from random file:')
print(df_filtered)
