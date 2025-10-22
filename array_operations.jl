# Julia script for basic array operations

using Statistics

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional array operations
array_length = length(arr)
println("Length of array: ", array_length)

array_max = maximum(arr)
println("Maximum value: ", array_max)

array_min = minimum(arr)
println("Minimum value: ", array_min)

# Calculate standard deviation
array_std = std(arr)
println("Standard deviation: ", array_std)

# Create another array for more operations
arr2 = [2, 4, 6, 8, 10]

println("\nSecond array: ", arr2)

# Element-wise operations
elementwise_sum = arr2 .+ arr[1:5]  # Adding first 5 elements of arr to arr2
println("Element-wise sum (arr2 + first 5 elements of arr): ", elementwise_sum)

# Dot product (take same length arrays for dot product)
min_len = min(length(arr), length(arr2))
dot_product = dot(arr[1:min_len], arr2[1:min_len])
println("Dot product of first $(min_len) elements: ", dot_product)

# Using some built-in functions
println("\nUsing built-in functions:")
println("Cumulative sum: ", cumsum(arr))
println("Sorted array: ", sort(arr, rev=true))