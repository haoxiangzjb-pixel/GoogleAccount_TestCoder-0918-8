import random
import os

# 创建一个表存储学生成绩 (用Python字典表示)
student_grades = [
    {"name": "Alice", "score": 85},
    {"name": "Bob", "score": 92},
    {"name": "Charlie", "score": 78},
    {"name": "Diana", "score": 96},
    {"name": "Eve", "score": 88}
]

# 计算平均分的函数
def calculate_average(grades):
    total = 0
    count = 0
    
    for student in grades:
        total += student["score"]
        count += 1
    
    if count > 0:
        return total / count
    else:
        return 0

# 计算平均分
average = calculate_average(student_grades)

# 生成随机文件名
random_name = f"student_data_{random.randint(10000, 99999)}.lua"

# 创建并写入文件
with open(random_name, "w") as file:
    file.write("-- 学生成绩数据文件\n")
    file.write("local student_data = {\n")
    
    for student in student_grades:
        file.write(f'    {{name = "{student["name"]}", score = {student["score"]}}},\n')
    
    file.write("}\n")
    file.write(f"local average_score = {average:.2f}\n")
    file.write("\n-- 返回数据\n")
    file.write("return {\n")
    file.write("    students = student_data,\n")
    file.write("    average = average_score\n")
    file.write("}\n")

print(f"学生成绩数据已保存到文件: {random_name}")
print(f"平均分: {average:.2f}")

# 验证文件是否创建成功
if os.path.exists(random_name):
    print(f"文件 {random_name} 已成功创建")
else:
    print(f"文件 {random_name} 创建失败")