# Create sample data
data <- data.frame(
  category = c("A", "B", "C", "D", "E"),
  values = c(23, 45, 56, 78, 32)
)

# Create bar plot
png("bar_chart.png", width = 800, height = 600)
barplot(data$values, 
        names.arg = data$category,
        main = "Sample Bar Chart",
        xlab = "Category",
        ylab = "Values",
        col = "lightblue",
        border = "black")
dev.off()

# Alternative using ggplot2 (uncomment if you want to use ggplot2 instead)
# library(ggplot2)
# p <- ggplot(data, aes(x = category, y = values)) +
#   geom_bar(stat = "identity", fill = "lightblue", color = "black") +
#   labs(title = "Sample Bar Chart",
#        x = "Category",
#        y = "Values")
# ggsave("bar_chart.png", plot = p, width = 8, height = 6)