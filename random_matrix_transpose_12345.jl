# Julia script to create a matrix and perform transpose operation
# Randomly named file as requested

println("Creating and transposing matrices in Julia...")

# Create a 3x3 matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original 3x3 Matrix:")
display(matrix)

# Transpose the matrix
transposed_matrix = transpose(matrix)

println("\nTransposed 3x3 Matrix:")
display(transposed_matrix)

# Create a non-square matrix to demonstrate transpose operation
matrix2 = [1 2 3 4; 5 6 7 8; 9 10 11 12]

println("\nOriginal 3x4 Matrix:")
display(matrix2)

transposed_matrix2 = transpose(matrix2)

println("\nTransposed 4x3 Matrix (from 3x4):")
display(transposed_matrix2)

# Create another matrix to demonstrate transpose operation
another_matrix = [10 15; 20 25; 30 35]

println("\nAnother 3x2 Matrix:")
display(another_matrix)

another_transposed = transpose(another_matrix)

println("\nTransposed 3x2 Matrix (to 2x3):")
display(another_transposed)

println("\nMatrix transpose operations completed successfully!")