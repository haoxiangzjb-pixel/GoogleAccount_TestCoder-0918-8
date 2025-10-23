import random
import string

def print_hello():
    """Function that prints 'Привет, мир!'"""
    print('Привет, мир!')

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.py'

# Save the function to a file with the random name
with open(f'/workspace/{random_name}', 'w', encoding='utf-8') as f:
    f.write('''def print_hello():
    """Function that prints 'Привет, мир!'"""
    print('Привет, мир!')

# Call the function
print_hello()
''')

print(f"Function saved to file: {random_name}")