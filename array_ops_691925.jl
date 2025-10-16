# Julia script for basic array operations

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return mean(arr)
end

# Function to demonstrate basic array operations
function array_operations_demo()
    # Create a sample array
    sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    
    println("Sample array: ", sample_array)
    
    # Calculate and display sum
    arr_sum = calculate_sum(sample_array)
    println("Sum of array elements: ", arr_sum)
    
    # Calculate and display mean
    arr_mean = calculate_mean(sample_array)
    println("Mean of array elements: ", arr_mean)
    
    # Additional operations
    println("Maximum value: ", maximum(sample_array))
    println("Minimum value: ", minimum(sample_array))
    println("Length of array: ", length(sample_array))
end

# Import Statistics module for mean function
using Statistics

# Run the demo
array_operations_demo()