import psutil
import csv
import tempfile
import os

# Get a list of all process information
process_list = []
for proc in psutil.process_iter(['pid', 'name', 'username', 'status']):
    try:
        # Get process information
        pinfo = proc.info
        process_list.append(pinfo)
    except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
        # Handle processes that might have disappeared or are inaccessible
        pass

# Generate a random file name with .csv extension using tempfile
random_file_path = tempfile.NamedTemporaryFile(mode='w', delete=False, suffix='.csv', prefix='processes_').name

# Write the process list to the CSV file
with open(random_file_path, 'w', newline='', encoding='utf-8') as csvfile:
    if process_list:
        fieldnames = process_list[0].keys()
        writer = csv.DictWriter(csvfile, fieldnames=fieldnames)

        writer.writeheader()
        for proc_info in process_list:
            writer.writerow(proc_info)
    else:
        # Write a header even if no processes were found (unlikely)
        writer = csv.writer(csvfile)
        writer.writerow(['pid', 'name', 'username', 'status'])

print(f"Process list exported to {random_file_path}")