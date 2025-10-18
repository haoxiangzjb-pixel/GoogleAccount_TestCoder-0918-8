class Crystal:
    def __init__(self):
        self._queue = []

    def enqueue(self, item):
        """Add an item to the end of the queue."""
        self._queue.append(item)

    def dequeue(self):
        """Remove and return the item from the front of the queue."""
        if self.is_empty():
            raise IndexError("dequeue from empty queue")
        return self._queue.pop(0)

    def is_empty(self):
        """Check if the queue is empty."""
        return len(self._queue) == 0

    def size(self):
        """Return the size of the queue."""
        return len(self._queue)

    def peek(self):
        """Return the front item without removing it from the queue."""
        if self.is_empty():
            raise IndexError("peek from empty queue")
        return self._queue[0]
