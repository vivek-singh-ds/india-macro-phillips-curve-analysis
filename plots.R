library(ggplot2)
library(patchwork)

csv_path <- file.choose()
df <- read.csv(csv_path)

fit <- lm(cpi_inflation ~ unemployment, data = df)
r2 <- round(summary(fit)$r.squared, 4)
pval <- round(summary(fit)$coefficients[2, 4], 4)

p1 <- ggplot(df, aes(x = year)) +
  geom_line(aes(y = cpi_inflation, color = "CPI Inflation (%)"), linewidth = 1) +
  geom_line(aes(y = unemployment, color = "Unemployment (%)"), linewidth = 1) +
  geom_vline(xintercept = 2015, linetype = "dashed", color = "grey40") +
  labs(title = "Trend (1991-2025)", x = "Year", y = "Percent (%)", color = "") +
  theme_minimal(base_size = 11) +
  theme(legend.position = "bottom")

p2 <- ggplot(df, aes(x = unemployment, y = cpi_inflation)) +
  geom_point(color = "#1f4e79", size = 2.4, alpha = 0.85) +
  geom_smooth(method = "lm", se = TRUE, color = "#c0392b") +
  annotate(
    "text",
    x = Inf, y = Inf,
    label = paste0("R2 = ", r2, "\np = ", pval),
    hjust = 1.1, vjust = 1.4, size = 3.5
  ) +
  labs(title = "Phillips Curve Scatter", x = "Unemployment (%)", y = "CPI Inflation (%)") +
  theme_minimal(base_size = 11)

final_plot <- (p1 | p2) +
  plot_annotation(
    title = "Does the Phillips Curve Hold in India? (1991-2025)",
    caption = "Data: World Bank Open Data | Stack: SQL, Python, R | Vivek Singh"
  )

print(final_plot)

out_file <- file.path(dirname(csv_path), "india_phillips_curve_visual.png")
ggsave(out_file, final_plot, width = 11, height = 5, dpi = 300)
message("Saved chart to: ", out_file)
ggsave(out_file, final_plot, width = 11, height = 5, dpi = 300)

p2_clean <- p2 + annotate("label", x = -Inf, y = Inf, label = paste0("R2 = ", r2, "\np = ", pval), hjust = -0.1, vjust = 1.3, size = 3.5, fill = "white")
final_plot <- (p1 | p2_clean) + plot_annotation(title = "Does the Phillips Curve Hold in India? (1991-2025)", caption = "Data: World Bank Open Data | Stack: SQL, Python, R | Vivek Singh")
ggsave(out_file, final_plot, width = 11, height = 5, dpi = 300)