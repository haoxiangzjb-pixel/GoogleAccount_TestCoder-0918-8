# Crystal class for managing a queue
class Crystal
  def initialize
    @queue = [] of Int32 | String | Float64 | Bool
  end

  # Add an element to the back of the queue
  def enqueue(element)
    @queue << element
  end

  # Remove and return the front element of the queue
  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    end
    @queue.shift
  end

  # Return the front element without removing it
  def peek
    if @queue.empty?
      raise "Queue is empty"
    end
    @queue.first
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Return the size of the queue
  def size
    @queue.size
  end

  # Clear the queue
  def clear
    @queue.clear
  end

  # Display all elements in the queue
  def display
    puts @queue.inspect
  end
end

# Example usage:
# crystal_queue = Crystal.new
# crystal_queue.enqueue(1)
# crystal_queue.enqueue(2)
# crystal_queue.enqueue("hello")
# crystal_queue.display
# puts crystal_queue.dequeue
# puts crystal_queue.size