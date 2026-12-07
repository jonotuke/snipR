utils::globalVariables(
  c("m", "sd", "data", "Tx", "outcome", "predictor", "p", "y")
)
#' Plot quadrant plot
#'
#' @param seed seed for simulation
#'
#' @returns quadrant of plots
#'
#' @import patchwork
#' @export
#' @examples
#' plot_quad()
plot_quad <- function(seed = 2026) {
  withr::local_seed(seed)
  # side-by-side boxplot ----
  df <- tibble::tibble(
    Tx = LETTERS[1:3],
    m = c(5, 15, 10),
    sd = rep(1, 3)
  )
  p1 <- df |>
    dplyr::rowwise() |>
    dplyr::mutate(data = list(stats::rnorm(10, m, sd))) |>
    tidyr::unnest(data) |>
    ggplot2::ggplot(ggplot2::aes(Tx, data, fill = Tx)) +
    ggplot2::geom_boxplot(show.legend = FALSE) +
    harrypotter::scale_fill_hp_d("Ravenclaw") +
    ggplot2::labs(y = "Outcome") +
    ggplot2::theme_bw()
  # # filled bar-chart ----
  df <- tibble::tibble(
    Tx = sample(LETTERS[1:3], size = 100, replace = TRUE),
    outcome = sample(c("success", "failure"), size = 100, replace = TRUE),
  )
  p2 <- df |>
    ggplot2::ggplot(ggplot2::aes(Tx, fill = outcome)) +
    ggplot2::geom_bar(position = "dodge", col = "black") +
    harrypotter::scale_fill_hp_d("Ravenclaw") +
    ggplot2::labs(y = "Proportion", fill = NULL) +
    ggplot2::theme(
      legend.justification = "top",
      legend.key.size = ggplot2::unit(2, 'mm')
    ) +
    ggplot2::theme_bw()
  # scatterplot ----
  df <- tibble::tibble(
    predictor = stats::rnorm(100),
    outcome = 1 + 2 * predictor + stats::rnorm(100)
  )
  p3 <- df |>
    ggplot2::ggplot(ggplot2::aes(predictor, outcome)) +
    ggplot2::geom_point() +
    ggplot2::theme_bw()
  # logistic regression ----
  df <-
    tibble::tibble(
      x = stats::rnorm(100),
      p = exp(x) / (1 + exp(x)),
      y = stats::rbinom(100, 1, p)
    )
  p4 <- df |>
    ggplot2::ggplot(ggplot2::aes(x, y, col = y > 0)) +
    ggplot2::geom_point(show.legend = FALSE) +
    harrypotter::scale_colour_hp_d("Ravenclaw") +
    ggplot2::geom_smooth(
      ggplot2::aes(group = 1),
      method = "glm",
      method.args = list(family = "binomial"),
      se = FALSE,
      col = "black"
    ) +
    ggplot2::labs(
      x = "Predictor",
      y = "Outcome"
    ) +
    ggplot2::scale_y_continuous(
      breaks = c(0, 1),
      labels = c("failure", "success")
    ) +
    ggplot2::theme_bw()
  ((p4 + p2) / (p3 + p1))
}


if (sys.nframe() == 5) {
  plot_quad() |> print()
}
