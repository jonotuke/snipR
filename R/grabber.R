#' grabber
#'
#' @param name name of function
#' @param folder place to copy to
#'
#' @returns list of function files found
#'
#' @export
#' @examples
#' \dontrun{
#' grabber("grab", "~/Desktop/")
#' }
grabber <- function(name, folder) {
  in_files <- fs::dir_ls(here::here("R")) |>
    purrr::keep(\(x) stringr::str_detect(x, name))
  out_files <- in_files |>
    fs::path_file() |>
    purrr::map_chr(\(x) stringr::str_glue("{folder}{x}"))
  purrr::walk2(
    in_files,
    out_files,
    \(from, to) {
      fs::file_copy(from, to, overwrite = TRUE)
    }
  )
  in_files |> fs::path_file()
}

if (sys.nframe() == 5) {
  grabber("grab", "~/Desktop/") |> print()
}
