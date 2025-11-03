-- 生成随机命名的Lua文件，包含学生成绩表和平均分

-- 创建一个表存储学生成绩
local student_grades = {
    {name = "Alice", score = 85},
    {name = "Bob", score = 92},
    {name = "Charlie", score = 78},
    {name = "Diana", score = 96},
    {name = "Eve", score = 88}
}

-- 计算平均分的函数
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.score
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- 计算平均分
local average = calculate_average(student_grades)

-- 生成随机文件名
local random_name = "student_data_" .. math.random(10000, 99999) .. ".lua"

-- 创建并写入文件
local file = io.open(random_name, "w")
if file then
    file:write("-- 学生成绩数据文件\n")
    file:write("local student_data = {\n")
    
    for i, student in ipairs(student_grades) do
        file:write("    {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
    end
    
    file:write("}\n")
    file:write("local average_score = " .. string.format("%.2f", average) .. "\n")
    file:write("\n-- 返回数据\n")
    file:write("return {\n")
    file:write("    students = student_data,\n")
    file:write("    average = average_score\n")
    file:write("}\n")
    
    file:close()
    print("学生成绩数据已保存到文件: " .. random_name)
    print("平均分: " .. string.format("%.2f", average))
else
    print("无法创建文件: " .. random_name)
end