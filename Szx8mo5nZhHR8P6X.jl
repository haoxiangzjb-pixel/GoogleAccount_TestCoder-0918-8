# 创建一个矩阵
A = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵 A:")
display(A)
println()

# 对矩阵进行转置操作
A_transpose = transpose(A)

println("转置后的矩阵 A':")
display(A_transpose)
println()

# 验证转置操作
println("验证：原始矩阵的维度 $(size(A)) -> 转置后矩阵的维度 $(size(A_transpose))")

# 创建另一个随机矩阵示例
B = rand(3, 4)
println("\n随机矩阵 B:")
display(B)
println()

B_transpose = transpose(B)
println("B 的转置矩阵:")
display(B_transpose)
