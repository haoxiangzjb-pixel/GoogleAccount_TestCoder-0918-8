# R script to load CSV file and print summary statistics

# Load required library (if needed for advanced operations)
# library(readr)  # Alternative CSV loading library

# Load CSV file - replace 'data.csv' with your actual file name
# For this example, we'll assume the file is named 'data.csv'
# You can modify this path as needed
data_file <- "data.csv"

# Load the CSV file into a data frame
data <- read.csv(data_file, header = TRUE, stringsAsFactors = FALSE)

# Print the first few rows of the data
cat("First 6 rows of the dataset:\n")
print(head(data))

# Print basic summary statistics
cat("\nSummary statistics:\n")
print(summary(data))

# Print structure of the data
cat("\nData structure:\n")
str(data)

# Print dimensions of the data
cat("\nDimensions of the dataset (rows, columns):\n")
print(dim(data))

# Print column names
cat("\nColumn names:\n")
print(names(data))

# Additional statistics for numeric columns
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  cat("\nAdditional statistics for numeric columns:\n")
  print(sapply(data[numeric_cols], function(x) c(
    Mean = mean(x, na.rm = TRUE),
    Median = median(x, na.rm = TRUE),
    SD = sd(x, na.rm = TRUE),
    Min = min(x, na.rm = TRUE),
    Max = max(x, na.rm = TRUE)
  )))
}