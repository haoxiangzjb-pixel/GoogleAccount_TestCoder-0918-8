# Julia script to create a matrix and perform transpose operation

# Create a 3x3 matrix
A = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix:")
display(A)

# Perform transpose operation
At = transpose(A)

println("\nTransposed Matrix:")
display(At)

# Additional example with a different matrix
println("\nAnother example:")
B = [1 2; 3 4; 5 6]
println("Original Matrix B:")
display(B)

Bt = transpose(B)
println("Transposed Matrix B:")
display(Bt)

# Using the shorthand ' operator for transpose
println("\nUsing shorthand operator:")
println("A' (A transpose):")
display(A')
