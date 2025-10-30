# Load CSV file and print summary statistics
# Read the CSV file (replace 'data.csv' with your actual file path)
data <- read.csv("data.csv")

# Print the structure of the dataset
str(data)

# Print summary statistics
summary(data)

# Print the first few rows
head(data)

# Print dimensions of the dataset
dim(data)