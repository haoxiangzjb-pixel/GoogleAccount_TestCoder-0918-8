# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace "data.csv" with the path to your actual CSV file
data <- read.csv("data.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Additional statistics
print("Dimensions of the dataset:")
print(dim(data))

print("Column names:")
print(names(data))

print("First few rows:")
print(head(data))