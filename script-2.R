library(tidyverse)

# Had an OK filet mignon at Cheesecake Factory.

hist_p <- ggplot2::ggplot(ggplot2::diamonds, ggplot2::aes(carat)) +
  ggplot2::geom_histogram(
    bins = 120,
    color = "white",
    fill = "grey25",
    alpha = 0.8,
    linewidth = 0.75
  ) +
  ggplot2::labs(
    title = "Histogram of Carat (Weight) among 50,000 Diamonds",
    subtitle = "Carats just at or above meaningful numbers are very common",
    x = "Carat",
    y = "Number",
    caption = "diamonds dataset from ggplot2 package"
  ) +
  ggplot2::theme_minimal(base_size = 20) +
  ggplot2::theme(
    plot.title = ggplot2::element_text(size = 30, hjust = 0.5),
    plot.subtitle = ggplot2::element_text(size = 22, hjust = 0.5, margin = ggplot2::margin(b = 12)),
    axis.title = ggplot2::element_text(size = 22),
    axis.text = ggplot2::element_text(size = 18),
    plot.caption = ggplot2::element_text(size = 18, hjust = 1),
    panel.grid.major = ggplot2::element_line(color = "white", linewidth = 1),
    panel.grid.minor = ggplot2::element_blank(),
    panel.background = ggplot2::element_rect(fill = "grey90", color = "grey90"),
    plot.background = ggplot2::element_rect(fill = "grey90", color = "grey90"),
    legend.position = "none"
  ) +
  ggplot2::coord_cartesian(xlim = c(0, 5)) +
  ggplot2::scale_y_continuous(labels = scales::label_comma())

ggsave(plot = hist_p, file = "diamonds.png", width = 12, height = 8)

