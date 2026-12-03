utils::globalVariables(
  c("lines")
)
#' Search a folder of R files for a term
#'
#' @param term search term
#' @param folder folder to search
#'
#' @return tibble with filename and line(s)
#' @export
#' @examples
#' \dontrun{
#' finder("grab")
#' }
finder <- function(term, folder = NULL) {
  checkmate::assert_character(term)

  if (is.null(folder)) {
    folder <- here::here("R")
  }
  files <- fs::dir_ls(folder)

  search_file <- function(file, term) {
    lines <- readr::read_lines(file)
    idx <- which(stringr::str_detect(lines, term))
    idx
    if (length(idx) == 0) {
      lines <- NA
    } else {
      lines <- lines[idx]
    }
    lines
    tbl <- tibble::tibble(
      file = fs::path_file(file),
      lines = lines
    ) |>
      dplyr::mutate(
        lines = stringr::str_trim(lines)
      )
  }

  files |>
    purrr::map(search_file, term) |>
    purrr::list_rbind() |>
    dplyr::filter(!is.na(lines))
}

if (sys.nframe() == 5) {
  finder("grab") |> print()
}
