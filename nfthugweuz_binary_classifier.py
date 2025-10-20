import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    \"\
    A simple neural network for binary classification.
    \"\
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (single output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch norm
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch norm
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation (for binary classification)
        x = torch.sigmoid(self.fc3(x))
        
        return x

def create_random_filename():
    \"\Generate a random filename for the model file.\""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f'/workspace/{random_name}_binary_classifier.py'

# Example usage:
if __name__ == '__main__':
    # Define input size (number of features)
    input_size = 10  # Change this according to your data
    
    # Create an instance of the model
    model = BinaryClassifier(input_size=input_size)
    
    # Print the model architecture
    print('Model Architecture:')
    print(model)
    
    # Example of how to use the model with dummy data
    dummy_input = torch.randn(32, input_size)  # Batch of 32 samples
    output = model(dummy_input)
    print(f'\nInput shape: {dummy_input.shape}')
    print(f'Output shape: {output.shape}')
    print(f'Sample output (first 5 values): {output[:5].flatten()}')
    
    # Save the model's state dict
    torch.save(model.state_dict(), '/workspace/binary_classifier_model.pth')
    print('\nModel state dictionary saved to \'binary_classifier_model.pth\'')
