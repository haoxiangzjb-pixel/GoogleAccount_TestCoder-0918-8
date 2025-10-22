import numpy as np

def matrix_multiply(A, B):
    """
    Performs matrix multiplication of two numpy arrays.
    
    Args:
        A (numpy.ndarray): First matrix
        B (numpy.ndarray): Second matrix
    
    Returns:
        numpy.ndarray: Result of matrix multiplication A @ B
    """
    return np.dot(A, B)
    # Alternatively: return A @ B

if __name__ == "__main__":
    # Example matrices
    matrix_A = np.array([[1, 2], [3, 4]])
    matrix_B = np.array([[5, 6], [7, 8]])
    
    print("Matrix A:")
    print(matrix_A)
    print("\nMatrix B:")
    print(matrix_B)
    
    result = matrix_multiply(matrix_A, matrix_B)
    
    print("\nResult of A * B:")
    print(result)