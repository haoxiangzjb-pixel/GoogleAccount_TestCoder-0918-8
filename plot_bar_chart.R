# 创建一个简单的柱状图并保存

# 创建示例数据
data <- data.frame(
  category = c("A", "B", "C", "D"),
  values = c(10, 15, 7, 12)
)

# 绘制柱状图
png("bar_chart.png", width = 600, height = 400)
barplot(data$values, 
        names.arg = data$category,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "lightblue",
        border = "black")
dev.off()

# 也可以使用ggplot2绘制更美观的柱状图
if (!require(ggplot2)) {
  install.packages("ggplot2")
  library(ggplot2)
}

p <- ggplot(data, aes(x = category, y = values)) +
  geom_bar(stat = "identity", fill = "lightblue", color = "black") +
  labs(title = "使用ggplot2的柱状图",
       x = "类别",
       y = "数值") +
  theme_minimal()

# 保存ggplot2图表
ggsave("bar_chart_ggplot.png", plot = p, width = 6, height = 4)

print("柱状图已创建并保存为 bar_chart.png 和 bar_chart_ggplot.png")
print("R代码保存在 plot_bar_chart.R 文件中")