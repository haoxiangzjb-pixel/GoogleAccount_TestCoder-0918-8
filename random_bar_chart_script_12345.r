# R script to create a bar chart with random naming
# Generate sample data
set.seed(123)  # for reproducible random example
categories <- c("Product A", "Product B", "Product C", "Product D", "Product E")
values <- sample(10:100, 5)  # random values between 10 and 100

# Create bar chart
barplot(values, 
        names.arg = categories,
        main = "Random Bar Chart Example",
        xlab = "Products",
        ylab = "Sales",
        col = rainbow(length(categories)),
        border = "black")

# Save the plot to a file
png("random_bar_chart.png", width = 800, height = 600)
barplot(values, 
        names.arg = categories,
        main = "Random Bar Chart Example",
        xlab = "Products",
        ylab = "Sales",
        col = rainbow(length(categories)),
        border = "black")
dev.off()

# Print the data used for the chart
print(data.frame(Category = categories, Value = values))