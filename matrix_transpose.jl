# Julia script to create a matrix and perform transpose operation

# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix:")
display(matrix)

# Transpose the matrix
transposed_matrix = transpose(matrix)

println("\nTransposed Matrix:")
display(transposed_matrix)

# Another example with a non-square matrix
matrix2 = [1 2 3 4; 5 6 7 8]

println("\nSecond Original Matrix:")
display(matrix2)

transposed_matrix2 = transpose(matrix2)

println("\nSecond Transposed Matrix:")
display(transposed_matrix2)