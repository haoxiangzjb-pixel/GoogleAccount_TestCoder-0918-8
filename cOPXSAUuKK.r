# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'your_file.csv' with the actual path to your CSV file
csv_data <- read.csv("your_file.csv", header = TRUE)

# Print the structure of the data
print("Data Structure:")
str(csv_data)

# Print summary statistics
print("Summary Statistics:")
summary_stats <- summary(csv_data)
print(summary_stats)

# Print dimensions of the dataset
print(paste("Dataset Dimensions:", dim(csv_data)[1], "rows and", dim(csv_data)[2], "columns"))

# Print first few rows
print("First 6 rows:")
print(head(csv_data))

# If the dataset has numeric columns, calculate additional statistics
numeric_cols <- sapply(csv_data, is.numeric)
if(any(numeric_cols)) {
  print("Additional statistics for numeric columns:")
  
  # Calculate means for numeric columns
  numeric_means <- sapply(csv_data[numeric_cols], mean, na.rm = TRUE)
  print(paste("Means:", paste(numeric_means, collapse = ", ")))
  
  # Calculate standard deviations for numeric columns
  numeric_sds <- sapply(csv_data[numeric_cols], sd, na.rm = TRUE)
  print(paste("Standard deviations:", paste(numeric_sds, collapse = ", ")))
}