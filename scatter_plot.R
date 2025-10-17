# Script to create a scatter plot and save it with a random filename
# Set the random filename (pre-generated)
output_file <- "tmp.ymWhzC0DD8.png"

# Generate some random data
set.seed(42)  # For reproducible results
x <- rnorm(50)
y <- rnorm(50)

# Create the scatter plot
plot(x, y, main="Scatter Plot", xlab="X-axis", ylab="Y-axis")

# Save the plot to the specified file
png(output_file)
plot(x, y, main="Scatter Plot", xlab="X-axis", ylab="Y-axis")
dev.off()

cat("Scatter plot saved to:", output_file, "\n")

# To run this script, ensure R is installed on your system
# and execute it using the command: Rscript scatter_plot.R