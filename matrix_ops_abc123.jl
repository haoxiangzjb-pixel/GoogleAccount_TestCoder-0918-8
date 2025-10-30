# Randomly named Julia script for matrix creation and transpose operations

println("Julia Matrix Operations Demo")

# Create a sample 4x4 matrix
A = [2 4 6 8; 1 3 5 7; 9 11 13 15; 10 12 14 16]

println("Original 4x4 Matrix A:")
display(A)

# Perform transpose operation
A_transpose = A'

println("\nTransposed Matrix A':")
display(A_transpose)

# Create another matrix
B = [1 0 0; 0 1 0; 0 0 1; 1 1 1]

println("\nOriginal 4x3 Matrix B:")
display(B)

# Transpose B
B_transpose = B'

println("\nTransposed Matrix B':")
display(B_transpose)

# Demonstrate that transpose of transpose gives original matrix
C = [5 6 7; 8 9 10]
C_double_transpose = C''

println("\nOriginal 2x3 Matrix C:")
display(C)

println("\nDouble Transpose of C (C''):")
display(C_double_transpose)

println("\nAll matrix operations completed successfully!")