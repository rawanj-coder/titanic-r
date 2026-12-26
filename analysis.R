library(ggplot2)
df <- read.csv("titanic.csv")
print(nrow(df))
print(mean(df$Age, na.rm = TRUE))
p <- ggplot(df, aes(x = Age)) +
  geom_histogram(binwidth = 5, na.rm = TRUE) +
  labs(title = "Distribution of Age",
       x = "Age",
       y = "Frequency")
ggsave("age_hist.png", plot = p)