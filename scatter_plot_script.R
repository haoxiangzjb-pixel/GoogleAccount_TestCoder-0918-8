# R script to create a scatter plot and save it with a random filename

# Load required libraries
library(ggplot2)

# Generate sample data
set.seed(123)  # For reproducible random numbers
x <- rnorm(100, mean = 50, sd = 15)
y <- 2 * x + rnorm(100, mean = 0, sd = 10)  # Linear relationship with some noise
data <- data.frame(x = x, y = y)

# Create a random filename
random_string <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
plot_filename <- paste0("scatter_plot_", random_string, ".png")

# Create the scatter plot
p <- ggplot(data, aes(x = x, y = y)) +
  geom_point(color = "blue", size = 2, alpha = 0.7) +
  labs(title = "Scatter Plot",
       x = "X Variable",
       y = "Y Variable") +
  theme_minimal()

# Save the plot with the random filename
ggsave(plot_filename, plot = p, width = 8, height = 6, dpi = 300)

cat("Scatter plot saved as:", plot_filename, "\n")