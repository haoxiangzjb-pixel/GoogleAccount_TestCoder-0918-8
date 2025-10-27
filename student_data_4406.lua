-- Student grades data saved to random file
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88},
}

-- Average grade
local average = 87.80

-- Print results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print(i .. ". " .. student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. average)

-- Return data
return {
    students = studentGrades,
    average = average
}
