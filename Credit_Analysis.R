# Credit rating analysis in base R
# Place Credit.csv in the same directory before running.
credit <- read.csv("Credit.csv", row.names = 1, stringsAsFactors = FALSE)
stopifnot(all(c("Income", "Limit", "Rating", "Cards", "Married", "Balance") %in% names(credit)))
credit$Gender <- trimws(credit$Gender)
credit$Married <- factor(trimws(credit$Married))

# Data validation and summary
print(dim(credit))
print(colSums(is.na(credit)))
print(head(credit[, 1:5]))
print(sapply(credit[c("Income", "Cards", "Gender")], class))
income_stats <- c(Mean = mean(credit$Income), Min = min(credit$Income),
                  Max = max(credit$Income), StDev = sd(credit$Income),
                  Variance = var(credit$Income))
print(income_stats)

# Exploratory visualization
boxplot(credit$Income, xlab = "Income", main = "Income distribution")
boxplot(Income ~ Gender, data = credit, xlab = "Gender", ylab = "Income",
        main = "Income by gender")
hist(credit$Rating, main = "Credit rating distribution", xlab = "Rating")
qqnorm(credit$Rating); qqline(credit$Rating)

# Explanatory regression models (in-sample, not deployed predictions)
simple_model <- lm(Rating ~ Income, data = credit)
multiple_model <- lm(Rating ~ Income + Limit + Cards + Married + Balance, data = credit)
print(summary(simple_model))
print(summary(multiple_model))
plot(Rating ~ Income, data = credit, xlab = "Income", ylab = "Credit rating",
     main = "Credit rating vs income")
abline(simple_model, col = "red", lwd = 2)
