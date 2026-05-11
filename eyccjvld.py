import redis

# Connect to Redis server (default: localhost:6379)
r = redis.Redis(host='localhost', port=6379, db=0)

# Set a key-value pair
r.set('my_key', 'my_value')

print("Key 'my_key' set to 'my_value' successfully!")
