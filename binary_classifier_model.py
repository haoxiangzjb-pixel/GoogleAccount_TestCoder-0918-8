import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

# Force CPU usage to avoid CUDA-related issues
torch.set_default_tensor_type('torch.FloatTensor')

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
        
    def forward(self, x):
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def create_random_filename():
    """Generate a random filename for the model script."""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"model_{random_string}.py"

if __name__ == "__main__":
    # Example usage:
    input_size = 10  # Number of input features
    
    # Create an instance of the model
    model = BinaryClassifier(input_size=input_size)
    
    print("Binary Classifier Model Architecture:")
    print(model)
    
    # Example forward pass with random data
    sample_input = torch.randn(5, input_size)  # Batch of 5 samples
    output = model(sample_input)
    print(f"\nSample input shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output values: {output.flatten()}")
    
    # Generate a random filename and save the model definition to it
    random_filename = create_random_filename()
    
    # Read this file and write its content to the new random filename
    with open(__file__, 'r') as source_file:
        content = source_file.read()
    
    with open(f'/workspace/{random_filename}', 'w') as target_file:
        target_file.write(content)
    
    print(f"\nModel code saved to: {random_filename}")