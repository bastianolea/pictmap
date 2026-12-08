#' Get picture files from a folder and its subfolders
#'
#' Recursively searches a directory for image files with the extensions
#' jpg, jpeg, png, heic, tif, or tiff.
#'
#' @param path A string giving the path to the directory to search.
#'
#' @returns A data frame with one row per picture file and the columns
#'   `path`, `size`, and `time` (file birth time).
#' @export
#'
#' @examples
#' \dontrun{
#' pictmap_pics("~/Pictures")
#' }
#'
#' pictmap_pics(demo_pictures())
#'
pictmap_pics <- function(path) {
  files <- fs::dir_info(path, recurse = TRUE) |>
    dplyr::filter(
      fs::path_ext(path) %in% c("jpg", "jpeg", "png", "heic", "tif", "tiff")
    ) |>
    dplyr::select(path, size, time = birth_time)

  return(files)
}
