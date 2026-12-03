#' Gets all possible models
#'
#' @param y outcome
#' @param xs list of preds
#' @param random random term
#' @param inter size of interaction term
#' @param marginality maintain marginality
#' @param null_model add null model
#'
#' @returns nest data frame
#'
#' @export
#' @examples
#' get_all_models(
#'    y = "height",
#'    xs = c("age", "weight", "sex"),
#'    rand = "(1 | subject) + (1 | observer)"
#'  )
get_all_models <- function(
  y,
  xs,
  random = NULL,
  inter = length(xs),
  marginality = TRUE,
  null_model = TRUE
) {
  inter <- min(
    inter,
    length(xs)
  )

  terms <- purrr::map(seq_len(inter), \(k) {
    utils::combn(xs, k, paste, collapse = ":")
  }) |>
    purrr::list_c()

  n <- length(terms)

  if (n > 20) {
    rlang::abort(
      "Too many candidate terms. lower inter"
    )
  }

  bits <- as.integer(2^(0:(n - 1)))
  subsets <- purrr::map(
    0:(2^n - 1),
    \(i) terms[bitwAnd(i, bits) > 0]
  )

  # Marginality check: each interaction's
  # immediate parents must be present
  is_marginality <- function(s) {
    purrr::every(s, \(t) {
      parts <- stringr::str_split_1(t, stringr::fixed(":"))
      if (length(parts) == 1) {
        return(TRUE)
      }
      parents <- utils::combn(
        parts,
        length(parts) - 1,
        stringr::str_flatten,
        collapse = ":"
      )
      all(parents %in% s)
    })
  }
  if (marginality) {
    subsets <- purrr::keep(subsets, is_marginality)
  }
  if (!null_model) {
    subsets <- purrr::discard(subsets, \(x) length(x) == 0)
  }

  # Order by model size
  subsets <- subsets[order(lengths(subsets))]

  tibble::tibble(
    y = y,
    random = random,
    xs = subsets
  ) |>
    dplyr::mutate(
      form = purrr::pmap(
        list(y, random, xs),
        \(y, r, xs) {
          stats::reformulate(
            termlabels = c(xs, r),
            response = y
          )
        }
      )
    )
}

if (sys.nframe() == 5) {
  pacman::p_load(conflicted, tidyverse, targets)
  get_all_models(
    y = "height",
    xs = c("age", "weight", "sex"),
    rand = "(1 | subject) + (1 | observer)"
  ) |>
    print()
}
