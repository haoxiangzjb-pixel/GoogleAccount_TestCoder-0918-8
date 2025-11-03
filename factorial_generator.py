import random
import string
import os

def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
        
    Returns:
        int: The factorial of n
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

def save_factorial_function_to_random_file():
    """
    Save the factorial function to a randomly named Python file.
    
    Returns:
        str: The name of the created file
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"{random_name}.py"
    
    # Define the content to save
    content = '''def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
        
    Returns:
        int: The factorial of n
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result
'''
    
    # Write the content to the file
    with open(filename, 'w') as f:
        f.write(content)
    
    print(f"Factorial function saved to {filename}")
    return filename

if __name__ == "__main__":
    # Generate and save the factorial function to a random file
    created_file = save_factorial_function_to_random_file()
    
    # Test the function by importing and using it
    import importlib.util
    spec = importlib.util.spec_from_file_location("factorial_module", created_file)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    
    # Test the imported function
    test_number = 5
    result = module.factorial(test_number)
    print(f"Factorial of {test_number} is {result}")