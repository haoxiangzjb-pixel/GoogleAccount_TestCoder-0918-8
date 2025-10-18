# This file was generated with a filtered DataFrame
import pandas as pd

# Filtered DataFrame (Age < 30)
data = [{'Name': 'Alice', 'Age': 25, 'City': 'New York', 'Salary': 50000}, {'Name': 'David', 'Age': 28, 'City': 'Tokyo', 'Salary': 55000}, {'Name': 'Eve', 'Age': 22, 'City': 'Sydney', 'Salary': 45000}, {'Name': 'Henry', 'Age': 27, 'City': 'Rome', 'Salary': 58000}]

filtered_df = pd.DataFrame(data)

print("Filtered DataFrame saved in this file:")
print(filtered_df)
