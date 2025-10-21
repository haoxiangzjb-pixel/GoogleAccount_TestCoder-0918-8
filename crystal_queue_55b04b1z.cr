# Crystal class for managing a queue
class CrystalQueue(T)
  def initialize
    @queue = Array(T).new
  end

  # Add an element to the back of the queue
  def enqueue(element : T)
    @queue << element
  end

  # Remove and return the front element of the queue
  def dequeue : T?
    @queue.shift
  end

  # Return the front element without removing it
  def peek : T?
    @queue.first?
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Get the size of the queue
  def size : Int32
    @queue.size
  end

  # Clear all elements from the queue
  def clear : Nil
    @queue.clear
  end

  # Convert the queue to a string representation
  def to_s : String
    @queue.to_s
  end
end

# Example usage:
# queue = CrystalQueue(String).new
# queue.enqueue("first")
# queue.enqueue("second")
# queue.enqueue("third")
# 
# puts queue.dequeue # => "first"
# puts queue.peek    # => "second"
# puts queue.size    # => 2