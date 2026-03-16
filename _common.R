set.seed(1234)

options(
  digits = 3,
  width = 72
)

suppressPackageStartupMessages({
  library(tidyverse)
  library(mirt)
  library(eRm)
})

# Shared constants
theta_range <- seq(-4, 4, by = 0.01)

# Shared ggplot theme
theme_irt <- function() {
  theme_minimal(base_size = 12) +
    theme(
      panel.grid.minor = element_blank(),
      plot.title = element_text(face = "bold"),
      plot.subtitle = element_text(color = "grey40")
    )
}
