# 创建一个矩阵并进行转置操作

# 定义一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
println(transposed_matrix)

# 创建另一个随机矩阵示例
random_matrix = rand(1:10, 3, 4)

println("\n随机矩阵 (3x4):")
println(random_matrix)

# 对随机矩阵进行转置
random_transposed = transpose(random_matrix)

println("\n转置后的随机矩阵 (4x3):")
println(random_transposed)