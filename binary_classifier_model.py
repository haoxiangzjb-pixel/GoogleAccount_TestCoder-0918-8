import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)  # Output layer for binary classification
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))  # Sigmoid for binary classification
        return x

def create_random_filename():
    """Generate a random filename for the model file."""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"model_{random_string}.py"

if __name__ == "__main__":
    # Example usage
    input_size = 10  # Number of input features
    model = BinaryClassifier(input_size)
    
    print(f"Model architecture:\n{model}")
    
    # Test the model with a random input
    test_input = torch.randn(1, input_size)
    output = model(test_input)
    print(f"Input shape: {test_input.shape}")
    print(f"Output: {output.item():.4f} (probability)")
    print(f"Prediction: {'Positive' if output.item() > 0.5 else 'Negative'}")
    
    # Generate random string for filename
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    
    # Save the model weights
    torch.save(model.state_dict(), f"model_weights_{random_string}.pth")
    print(f"\nModel weights saved to 'model_weights_{random_string}.pth'")
    
    # Save this code to a randomly named .py file
    import os
    random_py_filename = f"/workspace/{random_string}_binary_classifier.py"
    with open(__file__, 'r') as original_file:
        code_content = original_file.read()
    
    with open(random_py_filename, 'w') as new_file:
        new_file.write(code_content)
    
    print(f"Code saved to randomly named file: {random_py_filename}")