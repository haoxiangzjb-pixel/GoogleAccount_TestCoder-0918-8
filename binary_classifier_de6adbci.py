import torch
import torch.nn as nn
import torch.nn.functional as F
import torch.optim as optim

class BinaryClassifier(nn.Module):
    """
    A PyTorch neural network model for binary classification.
    This model consists of an input layer, two hidden layers, and an output layer.
    The output uses sigmoid activation for binary classification.
    """
    
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        """
        Initialize the binary classifier model.
        
        Args:
            input_size (int): Number of input features
            hidden_size1 (int): Size of the first hidden layer (default: 64)
            hidden_size2 (int): Size of the second hidden layer (default: 32)
            dropout_rate (float): Dropout rate for regularization (default: 0.2)
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        """
        Forward pass of the neural network.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
        
        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) with sigmoid activation
        """
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation (for binary classification)
        x = torch.sigmoid(self.fc3(x))
        
        return x

def train_model(model, train_loader, epochs=10, learning_rate=0.001):
    """
    Train the binary classifier model.
    
    Args:
        model (nn.Module): The binary classifier model to train
        train_loader (DataLoader): DataLoader containing training data
        epochs (int): Number of training epochs (default: 10)
        learning_rate (float): Learning rate for optimizer (default: 0.001)
    """
    # Define loss function and optimizer
    criterion = nn.BCELoss()  # Binary Cross Entropy Loss
    optimizer = optim.Adam(model.parameters(), lr=learning_rate)
    
    model.train()
    for epoch in range(epochs):
        total_loss = 0
        for batch_idx, (data, target) in enumerate(train_loader):
            optimizer.zero_grad()  # Clear gradients
            output = model(data)  # Forward pass
            loss = criterion(output.squeeze(), target.float())  # Calculate loss
            loss.backward()  # Backward pass
            optimizer.step()  # Update weights
            
            total_loss += loss.item()
        
        avg_loss = total_loss / len(train_loader)
        print(f'Epoch [{epoch+1}/{epochs}], Loss: {avg_loss:.4f}')

def evaluate_model(model, test_loader):
    """
    Evaluate the binary classifier model.
    
    Args:
        model (nn.Module): The trained binary classifier model
        test_loader (DataLoader): DataLoader containing test data
    
    Returns:
        float: Accuracy of the model on the test set
    """
    model.eval()
    correct = 0
    total = 0
    
    with torch.no_grad():  # Disable gradient computation
        for data, target in test_loader:
            outputs = model(data)
            predicted = (outputs.squeeze() > 0.5).float()  # Convert probabilities to binary predictions
            total += target.size(0)
            correct += (predicted == target.float()).sum().item()
    
    accuracy = 100 * correct / total
    return accuracy

# Example usage:
if __name__ == "__main__":
    # Example of how to use the model
    input_size = 10  # Example: 10 input features
    model = BinaryClassifier(input_size=input_size)
    
    # Print model architecture
    print("Model Architecture:")
    print(model)
    
    # Example forward pass with random data
    sample_input = torch.randn(5, input_size)  # Batch of 5 samples with 10 features each
    output = model(sample_input)
    print(f"\nSample input shape: {sample_input.shape}")
    print(f"Sample output shape: {output.shape}")
    print(f"Sample output (probabilities): {output.squeeze()}")