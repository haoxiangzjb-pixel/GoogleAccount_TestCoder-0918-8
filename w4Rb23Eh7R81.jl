# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate maximum value in array
function find_maximum(arr)
    return maximum(arr)
end

# Function to calculate minimum value in array
function find_minimum(arr)
    return minimum(arr)
end

# Function to calculate standard deviation of array
function calculate_std(arr)
    return std(arr)
end

# Example usage
using Statistics

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Sample Array: ", sample_array)
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Maximum: ", find_maximum(sample_array))
println("Minimum: ", find_minimum(sample_array))
println("Standard Deviation: ", calculate_std(sample_array))

# Test with another array
another_array = [2.5, 4.7, 1.2, 8.9, 5.3]

println("\nAnother Array: ", another_array)
println("Sum: ", calculate_sum(another_array))
println("Mean: ", calculate_mean(another_array))
println("Maximum: ", find_maximum(another_array))
println("Minimum: ", find_minimum(another_array))
println("Standard Deviation: ", calculate_std(another_array))