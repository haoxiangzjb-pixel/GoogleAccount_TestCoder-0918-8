# Create a multidimensional array in Julia
# Create a 3D array (4x3x2)
array = Array{Float64, 3}(undef, 4, 3, 2)

# Fill the array with some values
for i in 1:4
    for j in 1:3
        for k in 1:2
            array[i, j, k] = i * 100 + j * 10 + k
        end
    end
end

# Display the array
println("Created 3D array:")
println(array)

# Generate a random filename
using Random
random_name = "array_" * randstring(10) * ".dat"

# Save the array to a file using built-in Serialization
using Serialization
serialize(random_name, array)

println("Array saved to file: ", random_name)