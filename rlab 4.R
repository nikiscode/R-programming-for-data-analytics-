# EXPERIMENT 2: CENTRAL TENDENCY AND DISPERSION

# Step 1: Install and load required package

if (!requireNamespace("moments", quietly = TRUE)) {
  install.packages("moments")
}

library(moments)


# Step 2: Create a dataset

marks <- c(12, 15, 18, 18, 20,
           22, 25, 25, 25, 30)


# Step 3: Display the dataset

cat("Dataset:\n")
print(marks)


# Step 4: Measures of Central Tendency

# Calculate Mean
mean_value <- mean(marks)

# Calculate Median
median_value <- median(marks)

# Calculate Mode
find_mode <- function(x) {
  frequency <- table(x)
  modes <- names(frequency)[frequency == max(frequency)]
  as.numeric(modes)
}

mode_value <- find_mode(marks)


# Step 5: Measures of Dispersion

# Calculate Minimum
minimum <- min(marks)

# Calculate Maximum
maximum <- max(marks)

# Calculate Range
range_value <- diff(range(marks))

# Calculate Variance
variance_value <- var(marks)

# Calculate Standard Deviation
sd_value <- sd(marks)


# Step 6: Calculate Skewness and Kurtosis

skewness_value <- moments::skewness(marks)

kurtosis_value <- moments::kurtosis(marks)


# Step 7: Display Results

cat("\n--- Measures of Central Tendency ---\n")

cat("Mean:", mean_value, "\n")
cat("Median:", median_value, "\n")
cat("Mode:", mode_value, "\n")


cat("\n--- Measures of Dispersion ---\n")

cat("Minimum:", minimum, "\n")
cat("Maximum:", maximum, "\n")
cat("Range:", range_value, "\n")
cat("Variance:", variance_value, "\n")
cat("Standard Deviation:", sd_value, "\n")


cat("\n--- Distribution Measures ---\n")

cat("Skewness:", skewness_value, "\n")
cat("Kurtosis:", kurtosis_value, "\n")


# END OF EXPERIMENT 2
