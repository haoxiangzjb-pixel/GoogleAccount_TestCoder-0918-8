class QueueManager
  def initialize
    @queue = [] of String
  end

  def enqueue(item : String)
    @queue << item
  end

  def dequeue : String?
    @queue.shift
  end

  def peek : String?
    @queue.first?
  end

  def size : Int32
    @queue.size
  end

  def empty? : Bool
    @queue.empty?
  end

  def clear
    @queue.clear
  end

  def to_s
    @queue.join(", ")
  end
end

# Example usage
queue = QueueManager.new
queue.enqueue("First item")
queue.enqueue("Second item")
queue.enqueue("Third item")

puts "Current queue: #{queue}"
puts "Size: #{queue.size}"
puts "Peek: #{queue.peek}"
puts "Dequeue: #{queue.dequeue}"
puts "Current queue after dequeue: #{queue}"
puts "Size: #{queue.size}"