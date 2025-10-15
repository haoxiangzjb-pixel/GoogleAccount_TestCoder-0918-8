import redis
import random
import string

def set_random_key_value():
    # Generate a random key and value
    random_key = 'key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    random_value = 'value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    
    # Connect to Redis (assuming Redis is running on localhost:6379)
    try:
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Set the key-value pair in Redis
        result = r.set(random_key, random_value)
        
        if result:
            print(f"Successfully set key '{random_key}' with value '{random_value}' in Redis")
        else:
            print(f"Failed to set key '{random_key}' in Redis")
        
        # Verify the value was set correctly
        retrieved_value = r.get(random_key)
        print(f"Retrieved value for key '{random_key}': {retrieved_value}")
        
        return random_key, random_value
        
    except redis.ConnectionError:
        print("Could not connect to Redis server. Please ensure Redis is running.")
        return None, None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None, None

if __name__ == "__main__":
    key, value = set_random_key_value()