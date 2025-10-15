# Julia script for basic array operations
# This script demonstrates sum and mean operations on arrays

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array elements: ", sum_result)

# Calculate the mean of the array
mean_result = mean(arr)
println("Mean of array elements: ", mean_result)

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

# Function to calculate sum
function calculate_sum(array)
    total = 0
    for element in array
        total += element
    end
    return total
end

# Function to calculate mean
function calculate_mean(array)
    return calculate_sum(array) / length(array)
end

# Test custom functions
println("Custom sum function result: ", calculate_sum(arr))
println("Custom mean function result: ", calculate_mean(arr))