class Crystal
  def initialize
    @queue = [] of Object
  end

  def enqueue(item)
    @queue.push(item)
    puts "Added #{item} to queue"
  end

  def dequeue
    if @queue.empty?
      puts "Queue is empty"
      return nil
    else
      item = @queue.shift
      puts "Removed #{item} from queue"
      return item
    end
  end

  def peek
    if @queue.empty?
      puts "Queue is empty"
      return nil
    else
      return @queue.first
    end
  end

  def size
    return @queue.size
  end

  def empty?
    return @queue.empty?
  end

  def display
    if @queue.empty?
      puts "Queue is empty"
    else
      puts "Queue: #{@queue.join(' -> ')}"
    end
  end
end

# Example usage:
# crystal = Crystal.new
# crystal.enqueue("first")
# crystal.enqueue("second")
# crystal.display
# crystal.dequeue
# crystal.display