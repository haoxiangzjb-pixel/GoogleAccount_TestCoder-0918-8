-- Script to save student grades to a randomly named Lua file
math.randomseed(os.time()) -- Seed the random number generator

-- Generate a random filename
local randomName = "student_data_" .. math.random(1000, 9999) .. ".lua"

-- Student grades table
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculateAverage(grades)
    local sum = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        sum = sum + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate the average
local average = calculateAverage(studentGrades)

-- Create the content to be saved
local fileContent = "-- Student grades data saved to random file\n"
fileContent = fileContent .. "local studentGrades = {\n"

for i, student in ipairs(studentGrades) do
    fileContent = fileContent .. "    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n"
end

fileContent = fileContent .. "}\n\n"
fileContent = fileContent .. "-- Average grade\n"
fileContent = fileContent .. "local average = " .. string.format("%.2f", average) .. "\n\n"
fileContent = fileContent .. "-- Print results\n"
fileContent = fileContent .. "print(\"Student Grades:\")\n"
fileContent = fileContent .. "for i, student in ipairs(studentGrades) do\n"
fileContent = fileContent .. "    print(i .. \". \" .. student.name .. \": \" .. student.grade)\n"
fileContent = fileContent .. "end\n\n"
fileContent = fileContent .. "print(\"\\nAverage Grade: \" .. average)\n\n"
fileContent = fileContent .. "-- Return data\n"
fileContent = fileContent .. "return {\n"
fileContent = fileContent .. "    students = studentGrades,\n"
fileContent = fileContent .. "    average = average\n"
fileContent = fileContent .. "}"

-- Write the content to the randomly named file
local file = io.open(randomName, "w")
if file then
    file:write(fileContent)
    file:close()
    print("Student grades saved to: " .. randomName)
else
    print("Error: Could not create file " .. randomName)
end