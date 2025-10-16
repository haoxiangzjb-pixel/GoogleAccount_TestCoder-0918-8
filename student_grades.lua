-- Lua表存储学生成绩并计算平均分

-- 创建学生成绩表
local student_grades = {
    ["张三"] = 85,
    ["李四"] = 92,
    ["王五"] = 78,
    ["赵六"] = 88,
    ["钱七"] = 95,
    ["孙八"] = 87
}

-- 计算平均分
local total = 0
local count = 0

for name, grade in pairs(student_grades) do
    total = total + grade
    count = count + 1
end

local average = total / count

-- 打印结果
print("学生成绩列表：")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\n总分: " .. total)
print("学生人数: " .. count)
print("平均分: " .. string.format("%.2f", average))

-- 将数据保存到表中，包含成绩和平均分
local result_table = {
    grades = student_grades,
    total = total,
    count = count,
    average = average
}

-- 返回结果表
return result_table