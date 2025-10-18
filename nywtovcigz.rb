#!/usr/bin/env ruby

# Create an array of sample elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Using each block to iterate through the array and print elements
puts "Iterating through array using a block:"
array.each do |element|
  puts element
end

puts "\nUsing another approach with a different array:"
numbers = [1, 2, 3, 4, 5]
numbers.each { |num| puts "Number: #{num}" }