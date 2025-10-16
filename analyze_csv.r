# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'your_file.csv' with the actual path to your CSV file
data <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Additional statistics if the data contains numeric columns
print("Additional Statistics:")
print(paste("Number of rows:", nrow(data)))
print(paste("Number of columns:", ncol(data)))
print(paste("Column names:", paste(colnames(data), collapse = ", ")))

# If there are numeric columns, calculate means and standard deviations
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Means for numeric columns:")
  print(colMeans(data[sapply(data, is.numeric)], na.rm = TRUE))
  
  print("Standard deviations for numeric columns:")
  print(apply(data[sapply(data, is.numeric)], 2, sd, na.rm = TRUE))
}