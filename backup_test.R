############################################################
# Test Script: GFPOP Time Constraint Check
# File: test_gfpop_time_constraint_with_sample_data.R
# Purpose: Verify GFPOP segmentation respects time constraints
# Author: Aakriti Kushwaha
# Date: 13 January 2026
############################################################


library(gfpop)
library(ggplot2)


# Using simple graph with mean change detection
e1 <- Edge("normal",   "normal",   "null", penalty = 0, decay = 1)
e2 <- Edge("normal",   "noChange", "std",  penalty = 1, decay = 1)
e3 <- Edge("noChange", "normal",   "null", penalty = 0, decay = 1)

mygraph <- graph(e1, e2, e3)

data <- c(1, 2, 2, 3, 5, 6, 5, 7)

res <- gfpop(data, mygraph, type = "mean")

cat("Changepoints:", res$changepoints, "\n")
cat("Segment means:", res$parameters, "\n")
cat("States:", res$states, "\n")
cat("Global cost:", res$globalCost, "\n")

# -----------------------------
# Assign each data point its segment mean
segment_means <- numeric(length(data))
changepoints <- res$changepoints
start <- 1
for (i in seq_along(res$parameters)) {
  end <- changepoints[i]
  segment_means[start:end] <- res$parameters[i]
  start <- end + 1
}

plot_df <- data.frame(
  index = 1:length(data),
  value = data,
  mean  = segment_means
)

ggplot(plot_df, aes(x = index)) +
  geom_point(aes(y = value), color = "blue", size = 3) +
  geom_step(aes(y = mean), color = "red", linewidth = 1.2) +
  geom_vline(xintercept = res$changepoints, color = "purple", linetype = "dashed") +
  labs(
    title = "GFPOP Segmentation - Time Constraint Test",
    x = "Index",
    y = "Value"
  ) +
  theme_minimal()

