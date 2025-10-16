#!/usr/bin/env luajit
-- 运行学生成绩计算并将结果保存到随机命名的文件

-- 加载学生数据
local student_data = dofile("student_grades.lua")

-- 生成随机文件名
math.randomseed(os.time())
local random_name = "grades_output_" .. math.random(100000, 999999) .. ".lua"

-- 打开文件写入
local file = io.open(random_name, "w")

-- 写入Lua表数据
file:write("-- 学生成绩数据和平均分计算结果\n")
file:write("-- 生成时间: " .. os.date() .. "\n\n")

file:write("local result = {\n")
file:write("  grades = {\n")
for name, grade in pairs(student_data.grades) do
    file:write(string.format("    [\"%s\"] = %d,\n", name, grade))
end
file:write("  },\n")
file:write(string.format("  total = %d,\n", student_data.total))
file:write(string.format("  count = %d,\n", student_data.count))
file:write(string.format("  average = %.2f\n", student_data.average))
file:write("}\n\n")
file:write("return result\n")

-- 关闭文件
file:close()

print("学生成绩数据已保存到: " .. random_name)
print("\n数据内容:")
for name, grade in pairs(student_data.grades) do
    print(name .. ": " .. grade)
end
print("\n总分: " .. student_data.total)
print("学生人数: " .. student_data.count)
print("平均分: " .. string.format("%.2f", student_data.average))