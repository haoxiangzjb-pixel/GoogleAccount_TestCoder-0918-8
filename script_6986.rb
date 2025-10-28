# Ruby script using blocks to iterate through an array and print elements

# Define an array
my_array = ["apple", "banana", "cherry", "date", "elderberry"]

# Using each block to iterate through the array
puts "Using each block to iterate through the array:"
my_array.each do |element|
  puts element
end

puts ""

# Using each_with_index block
puts "Using each_with_index block:"
my_array.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

puts ""

# Using map block to transform elements
puts "Using map block to transform elements:"
capitalized_array = my_array.map do |element|
  element.capitalize
end
puts capitalized_array

# Using select block to filter elements
puts ""
puts "Using select block to filter elements (length > 5):"
long_names = my_array.select do |element|
  element.length > 5
end
puts long_names

