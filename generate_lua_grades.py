import random
import string
import os

def generate_random_filename(length=10, extension=".lua"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choice(string.ascii_lowercase) for _ in range(length))
    return random_name + extension

def calculate_average(grades):
    """Calculate the average of a list of grades."""
    if not grades:
        return 0
    return sum(grades) / len(grades)

# Create a table (list of dictionaries) to store student grades
student_grades = [
    {"name": "Alice", "grade": 85},
    {"name": "Bob", "grade": 92},
    {"name": "Charlie", "grade": 78},
    {"name": "Diana", "grade": 96},
    {"name": "Eve", "grade": 88}
]

# Extract grades to calculate average
grades = [student["grade"] for student in student_grades]
average_grade = calculate_average(grades)

print("Student Grades:")
for student in student_grades:
    print(f"{student['name']}: {student['grade']}")

print(f"\nAverage Grade: {average_grade:.2f}")

# Generate a random filename
filename = generate_random_filename()

# Write the data to the Lua file
with open(filename, 'w') as f:
    f.write("-- Student grades data\n")
    f.write("student_grades = {\n")
    for student in student_grades:
        f.write(f'    {{name = "{student["name"]}", grade = {student["grade"]}}},\n')
    f.write("}\n\n")
    f.write("-- Average grade\n")
    f.write(f"total_average = {average_grade:.2f}\n")

print(f"\nData saved to: {filename}")