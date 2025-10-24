import numpy as np

def perform_matrix_multiplication():
    """
    This script demonstrates matrix multiplication using NumPy.
    It creates two random matrices and multiplies them together.
    """
    print("Matrix Multiplication using NumPy")
    print("="*35)
    
    # Create two random matrices
    # Matrix A: 3x4
    matrix_a = np.random.rand(3, 4)
    print("Matrix A (3x4):")
    print(matrix_a)
    print()
    
    # Matrix B: 4x2
    matrix_b = np.random.rand(4, 2)
    print("Matrix B (4x2):")
    print(matrix_b)
    print()
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("Result of A × B (3x2):")
    print(result)
    print()
    
    print(f"Shape of result: {result.shape}")
    
    return result

if __name__ == "__main__":
    result_matrix = perform_matrix_multiplication()