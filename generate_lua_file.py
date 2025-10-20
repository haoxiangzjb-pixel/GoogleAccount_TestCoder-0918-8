import random
import string
import os

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "钱七", "score": 95}
]

# 计算平均分
def calculate_average(grades):
    total = sum(student["score"] for student in grades)
    return total / len(grades)

average = calculate_average(student_grades)

# 生成随机文件名
def generate_random_filename(length=8, extension=".lua"):
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(length))
    return random_string + extension

# 生成随机命名的Lua文件
random_filename = generate_random_filename()

lua_content = f'''-- Lua表存储学生成绩
local student_grades = {{
{",\n".join([f'    {{name = "{student["name"]}", score = {student["score"]}}}' for student in student_grades])}
}}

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

print("\\n平均分: " .. string.format("%.2f", average))

-- 返回数据以便在其他地方使用
return {{
    students = student_grades,
    average = {average}
}}
'''

# 写入文件
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write(lua_content)

print(f"已创建文件: {random_filename}")
print("文件内容:")
print(lua_content)