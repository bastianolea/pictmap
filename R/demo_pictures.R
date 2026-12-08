#' Demo pictures folder path
#'
#' Utility function to get the path to some demonstration pictures, so that the package can be tested easily.
#'
#' @returns Path to an internal folder with pictures.
#' @export
#'
#' @examples
#' demo_pictures()
demo_pictures <- function() {
  system.file("extdata", package = "pictmap", mustWork = TRUE)
}
