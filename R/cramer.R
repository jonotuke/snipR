#' Get Cramer for a dataframe
#'
#' @param df dataframe
#'
#' @returns matrix of pairwise Cramer
#'
#' @export
#' @examples
#' get_cramer(penguins)
get_cramer <- function(df) {
  df <- df |>
    dplyr::select(
      dplyr::where(\(x) is.factor(x) | is.character(x))
    )

  n <- ncol(df)
  if (n == 0) {
    rlang::abort("No factor or character cols")
  }

  M <- matrix(0, ncol = n, nrow = n)
  for (i in 1:n) {
    for (j in 1:n) {
      M[i, j] <- tryCatch(
        rstatix::cramer_v(df[[i]], df[[j]]),
        error = function(e) {
          var1 <- colnames(df[i])
          var2 <- colnames(df[j])
          cat(stringr::str_glue("Problems with {var1} and {var2}"))
          return(NA)
        }
      )
    }
  }
  # Add names
  labels <- colnames(df)
  labels <- stringr::str_sub(labels, 1, 20)
  rownames(M) <- labels
  colnames(M) <- labels
  return(M)
}
#' Plot Cramer matrix
#'
#' @param cramer cramer matrix from [get_cramer]
#'
#' @returns corrplot
#'
#' @export
#' @examples
#' get_cramer(penguins) |>
#' plot_cramer()
plot_cramer <- function(cramer) {
  cramer |>
    corrplot::corrplot(
      na.label = "x",
      tl.col = "black",
      col.lim = c(0, 1),
      method = "square"
    )
}

if (sys.nframe() == 5) {
  pacman::p_load(conflicted, tidyverse, targets)
  penguins |>
    as_tibble() |>
    select(where(is.numeric)) |>
    get_cramer() |>
    class() |>
    print()
}
