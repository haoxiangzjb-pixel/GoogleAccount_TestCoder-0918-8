-- Function to calculate average of a table of numbers
function calculate_average(grades)
    local sum = 0
    local count = 0
    
    for i, grade in ipairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    end
    
    return sum / count
end

-- Create a table to store student grades
student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Extract grades to a separate table
local grades = {}
for i, student in ipairs(student_grades) do
    table.insert(grades, student.grade)
end

-- Calculate the average grade
total_average = calculate_average(grades)

-- Print the results
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", total_average))

-- Save the data to a file with a random name
math.randomseed(os.time()) -- Seed the random number generator

-- Generate a random filename
local random_name = ""
for i = 1, 10 do
    random_name = random_name .. string.char(math.random(97, 122)) -- ASCII 'a' to 'z'
end
local filename = random_name .. ".lua"

-- Write the data to the file
local file = io.open(filename, "w")
if file then
    file:write("-- Student grades data\n")
    file:write("student_grades = {\n")
    for i, student in ipairs(student_grades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    file:write("}\n\n")
    file:write("-- Average grade\n")
    file:write("total_average = " .. string.format("%.2f", total_average) .. "\n")
    file:close()
    
    print("\nData saved to: " .. filename)
else
    print("Error: Could not create file " .. filename)
end