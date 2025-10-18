-- Function to calculate average of grades
function calculateAverage(grades)
    local sum = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return sum / count
    end
end

-- Create a table to store student grades
local studentGrades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- Calculate average grade
local totalAverage = calculateAverage(studentGrades)

-- Print the student grades and average
print("Student Grades:")
for name, grade in pairs(studentGrades) do
    print(name .. ": " .. grade)
end

print("\nAverage Grade: " .. string.format("%.2f", totalAverage))

-- Create a table with grades and average for saving
local resultTable = {
    grades = studentGrades,
    average = totalAverage
}

-- Generate random filename
math.randomseed(os.time())
local randomName = "grades_" .. math.random(10000, 99999) .. ".lua"

-- Convert table to string representation for saving
local function tableToString(tbl)
    local result = "{\n"
    for k, v in pairs(tbl) do
        if type(v) == "string" then
            result = result .. "    [\"" .. k .. "\"] = \"" .. v .. "\",\n"
        else
            result = result .. "    [\"" .. k .. "\"] = " .. v .. ",\n"
        end
    end
    result = result .. "}"
    return result
end

-- Save to random named file
local file = io.open(randomName, "w")
if file then
    file:write("-- Student grades and average\n")
    file:write("local studentData = {\n")
    file:write("    grades = " .. tableToString(studentGrades) .. ",\n")
    file:write("    average = " .. string.format("%.2f", totalAverage) .. "\n")
    file:write("}\n\nreturn studentData\n")
    file:close()
    print("\nData saved to: " .. randomName)
else
    print("Error: Could not create file " .. randomName)
end

-- Return the result table
return resultTable