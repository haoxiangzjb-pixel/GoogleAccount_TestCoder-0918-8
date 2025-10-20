import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .ini extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.ini"

def create_ini_file():
    """Create an INI configuration file with database settings"""
    ini_content = """[database]
host = localhost
port = 5432
username = dbuser
password = secret123
database_name = myapp_db
ssl_mode = require
connection_timeout = 30

[backup]
backup_host = backup.example.com
backup_port = 5432
backup_username = backup_user
backup_password = backup_secret
"""
    
    filename = generate_random_filename()
    filepath = f"/workspace/{filename}"
    
    with open(filepath, 'w') as f:
        f.write(ini_content)
    
    print(f"Created INI file: {filepath}")
    return filepath

if __name__ == "__main__":
    create_ini_file()