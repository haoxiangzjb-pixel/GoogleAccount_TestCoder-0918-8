class Queue
  def initialize
    @items = [] of Object
  end

  def enqueue(item)
    @items << item
  end

  def dequeue
    if empty?
      raise "Queue is empty"
    else
      @items.shift
    end
  end

  def front
    if empty?
      raise "Queue is empty"
    else
      @items.first
    end
  end

  def rear
    if empty?
      raise "Queue is empty"
    else
      @items.last
    end
  end

  def empty?
    @items.size == 0
  end

  def size
    @items.size
  end

  def clear
    @items.clear
  end

  def to_s
    @items.to_s
  end
end

# Example usage
queue = Queue.new
queue.enqueue(1)
queue.enqueue(2)
queue.enqueue(3)
puts "Queue size: #{queue.size}"
puts "Front item: #{queue.front}"
puts "Rear item: #{queue.rear}"
puts "Dequeued item: #{queue.dequeue}"
puts "Queue after dequeue: #{queue.to_s}"