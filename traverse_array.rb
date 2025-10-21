#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "遍历数组并打印每个元素："
array.each do |element|
  puts element
end

puts "\n使用另一种语法遍历数组："
# 也可以使用花括号语法
array.each { |item| puts "元素: #{item}" }

puts "\n使用map块转换数组（示例）："
# 使用map块创建新数组
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * num }
puts "数字元素的平方: #{squared_numbers}"

puts "\n使用times块（示例）："
# 使用times块重复操作
3.times { |i| puts "这是第 #{i+1} 次迭代" }