utils::globalVariables(
  c("x")
)
#' P-value plot
#'
#' @param f function, either z or t
#' @param z obs test statistic
#' @param dof for t-test
#' @param xlim limits of plot
#'
#' @returns ggplot of p-value
#'
#' @export
#' @examples
#' \dontrun{
#' plot_pv('z', 2, dof = 10)
#' }
plot_pv <- function(f = 'z', z = 1.96, dof, xlim = 3) {
  checkmate::assertNumber(z)
  checkmate::assert_choice(f, choices = c("t", "z"))

  # Get absolute value
  c <- abs(z)

  # Decide on function
  if (f == 'z') {
    x_lab <- 'z'
    y_lab <- 'f(z)'
    f <- function(x) {
      stats::dnorm(x)
    }
  } else {
    x_lab <- 't'
    y_lab <- 'f(t)'
    f <- function(x) {
      stats::dt(x, df = dof)
    }
  }
  df <- tibble::tibble(x = seq(-xlim, xlim, length = 1000))
  df <- df |> dplyr::mutate(p = f(x))
  lwr <- df |> dplyr::filter(x <= -c)
  upr <- df |> dplyr::filter(x >= c)
  mid <- df |> dplyr::filter(x < c, x > -c)
  p <- df |>
    ggplot2::ggplot(ggplot2::aes(x, p)) +
    ggplot2::geom_line() +
    ggplot2::labs(x = x_lab, y = y_lab) +
    ggplot2::geom_ribbon(
      data = lwr,
      ggplot2::aes(ymin = 0, ymax = p),
      fill = '#006699FF'
    ) +
    ggplot2::geom_ribbon(
      data = upr,
      ggplot2::aes(ymin = 0, ymax = p),
      fill = '#006699FF'
    ) +
    ggplot2::scale_x_continuous(breaks = c(-c, 0, c))
  p
}
if (sys.nframe() == 5) {
  plot_pv('z', 2, dof = 10) |> print()
}
