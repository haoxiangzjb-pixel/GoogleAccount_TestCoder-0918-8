import random
import string
import os

# Student grades data
student_grades = [
    {"name": "Alice", "grade": 85},
    {"name": "Bob", "grade": 92},
    {"name": "Charlie", "grade": 78},
    {"name": "Diana", "grade": 96},
    {"name": "Eve", "grade": 88}
]

# Calculate average
def calculate_average(grades):
    total = sum(student["grade"] for student in grades)
    return total / len(grades) if grades else 0

average = calculate_average(student_grades)

# Generate random filename
random_number = random.randint(1000, 9999)
filename = f"student_data_{random_number}.lua"

# Create Lua file content
lua_content = f"""-- Student grades data saved to random file
local studentGrades = {{
"""

for student in student_grades:
    lua_content += f'    {{name = "{student["name"]}", grade = {student["grade"]}}},\n'

lua_content += f"""}}

-- Average grade
local average = {average:.2f}

-- Print results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print(i .. ". " .. student.name .. ": " .. student.grade)
end

print("\\nAverage Grade: " .. average)

-- Return data
return {{
    students = studentGrades,
    average = average
}}
"""

# Write to file
with open(filename, 'w') as f:
    f.write(lua_content)

print(f"Student grades saved to: {filename}")