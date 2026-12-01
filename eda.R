# Mental Health Factors EDA in R

library(dplyr)
library(ggplot2)

data <- read.csv("Mental Health Dataset.csv")

head(data)
str(data)
summary(data)
dim(data)
colSums(is.na(data))

table(data$treatment)
table(data$Gender, data$treatment)
table(data$family_history, data$treatment)

ggplot(data, aes(x = treatment, fill = treatment)) +
  geom_bar() +
  ggtitle("Treatment - Yes vs No")

ggplot(data, aes(x = Gender, fill = treatment)) +
  geom_bar(position = "dodge") +
  ggtitle("Gender vs Treatment")

ggplot(data, aes(x = Age)) +
  geom_histogram(bins = 30, fill = "skyblue") +
  ggtitle("Age Distribution")

ggplot(data, aes(x = family_history, fill = treatment)) +
  geom_bar(position = "dodge") +
  ggtitle("Family History vs Treatment")
