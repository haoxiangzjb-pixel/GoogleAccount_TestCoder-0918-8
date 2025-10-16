import numpy as np

def perform_matrix_multiplication():
    """
    This function demonstrates matrix multiplication using NumPy.
    It creates two random matrices and multiplies them.
    """
    print("Matrix Multiplication using NumPy")
    print("="*35)
    
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)  # 3x4 matrix
    matrix_b = np.random.rand(4, 2)  # 4x2 matrix
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A * B (3x2):")
    print(result)
    
    # Verify dimensions
    print(f"\nDimensions: A{matrix_a.shape} * B{matrix_b.shape} = Result{result.shape}")
    
    return result

if __name__ == "__main__":
    result_matrix = perform_matrix_multiplication()