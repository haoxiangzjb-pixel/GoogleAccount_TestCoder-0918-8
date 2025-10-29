#!/usr/bin/env python3
"""
Python script to get list of processes and save to a file with random name.
This serves the same purpose as the PowerShell script but works in Linux environments.
"""

import psutil
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with a .txt extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"processes_{timestamp}_{random_string}.txt"

def get_processes():
    """Get list of running processes"""
    processes = []
    for proc in psutil.process_iter(['pid', 'name', 'username', 'status']):
        try:
            processes.append(proc.info)
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            pass  # Some processes might be inaccessible
    return processes

def save_processes_to_file(filename, processes):
    """Save the list of processes to a file"""
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(f"Process List - Generated on {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write("-" * 80 + "\n")
        for proc in processes:
            f.write(f"PID: {proc['pid']}, Name: {proc['name']}, User: {proc['username']}, Status: {proc['status']}\n")

def main():
    # Generate random filename
    filename = generate_random_filename()
    
    # Get list of processes
    processes = get_processes()
    
    # Save to file
    save_processes_to_file(filename, processes)
    
    print(f"Process list saved to {filename}")
    print(f"Total processes found: {len(processes)}")

if __name__ == "__main__":
    main()