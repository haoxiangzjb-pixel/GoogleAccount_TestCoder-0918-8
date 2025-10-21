# Load a CSV file and print summary statistics

# Load the CSV file (replace 'data.csv' with your actual file path)
# The header parameter assumes the first row contains column names
data <- read.csv("data.csv", header = TRUE)

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Additional statistics if the data contains numeric columns
print("Standard deviations:")
print(sapply(data, sd, na.rm = TRUE))

print("Means:")
print(sapply(data, mean, na.rm = TRUE))

print("Medians:")
print(sapply(data, median, na.rm = TRUE))

# Display the structure of the data
print("Data structure:")
str(data)

# Show first few rows
print("First 6 rows:")
head(data)