import os
import tempfile
import random
import string
from datetime import datetime

# 获取当前用户信息
user_info = {
    'UserName': os.environ.get('USER', os.environ.get('USERNAME', 'unknown')),
    'UserDomain': os.environ.get('USERDOMAIN', 'unknown'),
    'ComputerName': os.environ.get('HOSTNAME', os.environ.get('COMPUTERNAME', 'unknown')),
    'HomeDirectory': os.environ.get('HOME', os.environ.get('HOMEPATH', '/')),
    'UserProfile': os.environ.get('HOME', os.environ.get('USERPROFILE', '/')),
    'CurrentDirectory': os.getcwd(),
    'Date': datetime.now().strftime('%Y-%m-%d %H:%M:%S')
}

# 创建PowerShell格式的用户信息字符串
ps_content = f"""# Current User Information
UserName = '{user_info['UserName']}'
UserDomain = '{user_info['UserDomain']}'
ComputerName = '{user_info['ComputerName']}'
HomeDirectory = '{user_info['HomeDirectory']}'
UserProfile = '{user_info['UserProfile']}'
CurrentDirectory = '{user_info['CurrentDirectory']}'
Date = '{user_info['Date']}'
"""

# 生成随机的.ps1文件名
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.ps1'

# 将用户信息保存到随机命名的.ps1文件中
with open(random_filename, 'w') as f:
    f.write(ps_content)

print(f"Current user information saved to {random_filename}")