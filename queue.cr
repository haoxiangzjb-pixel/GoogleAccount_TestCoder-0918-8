class CrystalQueue
  property queue : Array(Any)

  def initialize
    @queue = Array(Any).new
  end

  def enqueue(item : Any)
    @queue << item
  end

  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.shift
    end
  end

  def peek
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.first
    end
  end

  def size
    @queue.size
  end

  def empty?
    @queue.empty?
  end

  def clear
    @queue.clear
  end

  def to_s
    @queue.to_s
  end
end

# Example usage:
# queue = CrystalQueue.new
# queue.enqueue(1)
# queue.enqueue("hello")
# queue.enqueue(3.14)
# puts queue.to_s           # => [1, "hello", 3.14]
# puts queue.dequeue        # => 1
# puts queue.size           # => 2
# puts queue.empty?         # => false