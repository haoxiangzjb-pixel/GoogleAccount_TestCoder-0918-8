import subprocess
import os
import tempfile

# Get the list of processes using ps command (similar to PowerShell Get-Process)
result = subprocess.run(['ps', 'aux'], capture_output=True, text=True)
processes = result.stdout

# Generate a random filename
random_filename = os.path.join(tempfile.gettempdir(), next(tempfile._get_candidate_names()) + ".txt")

# Save the processes to the file
with open(random_filename, 'w') as f:
    f.write(processes)

print(f"Process list saved to: {random_filename}")