# Julia script for basic array operations

using Statistics

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum
sum_result = sum(arr)
println("Sum of array elements: ", sum_result)

# Calculate mean
mean_result = mean(arr)
println("Mean of array elements: ", mean_result)

# Calculate other basic operations
max_val = maximum(arr)
min_val = minimum(arr)
println("Maximum value: ", max_val)
println("Minimum value: ", min_val)

# Length of the array
length_arr = length(arr)
println("Length of array: ", length_arr)

# Calculate median
median_result = median(arr)
println("Median of array elements: ", median_result)

# Square each element
squared_arr = arr .^ 2
println("Squared array: ", squared_arr)

# Calculate standard deviation
std_dev = std(arr)
println("Standard deviation: ", std_dev)

# Create another array for more operations
arr2 = [2, 4, 6, 8, 10]

println("\nSecond array: ", arr2)

# Element-wise addition
added = arr[1:length(arr2)] .+ arr2
println("Element-wise addition (first 5 elements): ", added)

# Element-wise multiplication
multiplied = arr[1:length(arr2)] .* arr2
println("Element-wise multiplication (first 5 elements): ", multiplied)