# Julia script for basic array operations

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array: ", array_mean)

# Additional array operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Create another array with random values
using Random
random_arr = rand(1:100, 10)  # 10 random integers between 1 and 100
println("Random array: ", random_arr)
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))

# Function to perform operations on any array
function array_stats(input_array)
    println("\n--- Array Statistics ---")
    println("Array: ", input_array)
    println("Sum: ", sum(input_array))
    println("Mean: ", mean(input_array))
    println("Length: ", length(input_array))
    println("Max: ", maximum(input_array))
    println("Min: ", minimum(input_array))
end

# Test the function
test_array = [2.5, 4.7, 1.2, 8.9, 5.3]
array_stats(test_array)