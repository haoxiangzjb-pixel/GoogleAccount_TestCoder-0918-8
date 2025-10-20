-- Lua表存储学生成绩
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分的函数
function calculate_average(grades)
    local total = 0
    for i, student in ipairs(grades) do
        total = total + student.score
    end
    return total / #grades
end

-- 计算平均分
local average = calculate_average(student_grades)

-- 打印结果
print("学生成绩:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.score)
end

print("\n平均分: " .. string.format("%.2f", average))

-- 返回数据以便在其他地方使用
return {
    students = student_grades,
    average = average
}