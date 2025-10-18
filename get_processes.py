import psutil
import random
import string

# Generate a random filename
random_name = "processes_" + str(random.randint(1, 10000)) + ".txt"

# Get the list of processes
processes = psutil.process_iter(['pid', 'name', 'username'])

with open(random_name, 'w', encoding='utf-8') as f:
    for process in processes:
        try:
            f.write(f"PID: {process.info['pid']}, Name: {process.info['name']}, User: {process.info['username']}\n")
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            # Handle cases where process might have terminated or is inaccessible
            pass

print(f"Process list saved to {random_name}")