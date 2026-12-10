
# LATENCY DATA ANALYSIS
# Research Technique with Statistical Methods

# 1. Load the dataset
latency <- read.csv("latency.csv")

# 2. Display the first six observations
head(latency)

# 3. Print summary statistics for each variable
cat("SUMMARY STATISTICS\n")
summary(latency)

# 4. Calculate additional descriptive statistics
numeric_data <- latency[sapply(latency, is.numeric)]

statistics <- data.frame(
  Mean = sapply(numeric_data, mean, na.rm = TRUE),
  Median = sapply(numeric_data, median, na.rm = TRUE),
  Standard_Deviation = sapply(numeric_data, sd, na.rm = TRUE),
  Minimum = sapply(numeric_data, min, na.rm = TRUE),
  Maximum = sapply(numeric_data, max, na.rm = TRUE)
)

cat("\nDETAILED STATISTICS\n")
print(statistics)


# 5. HISTOGRAM OF RESPONSE TIME


# Create output folder
if (!dir.exists("output")) {
  dir.create("output")
}

# Save histogram as PNG
png("output/response_time_histogram.png",
    width = 1000,
    height = 700)

hist(
  latency$latency_ms,
  main = "Histogram of Response Time",
  xlab = "Response Time (milliseconds)",
  ylab = "Frequency",
  col = "lightblue",
  border = "black"
)

dev.off()

# Display histogram in RStudio
hist(
  latency$latency_ms,
  main = "Histogram of Response Time",
  xlab = "Response Time (milliseconds)",
  ylab = "Frequency",
  col = "lightblue",
  border = "black"
)
