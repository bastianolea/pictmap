#' Extract GPS coordinates from picture metadata
#'
#' Reads EXIF metadata from the pictures listed in `data` and returns their
#' capture date and GPS coordinates. Intended to be used after [get_pictures()].
#' Pictures without GPS data are kept, with `NA` coordinates.
#'
#' @param data A data frame with a `path` column of picture file paths, such as
#'   the output of [get_pictures()].
#'
#' @return A tibble with columns `path`, `date` (original capture date-time as
#'   character), `lat`, and `lon`, sorted by `date` in descending order.
#'
#' @seealso [get_pictures()]
#'
#' @examples
#' \dontrun{
#' get_pictures(demo_pictures()) |>
#'   extract_gps_data()
#' }
extract_gps_data <- function(data) {
  if (!"path" %in% names(data)) {
    cli::cli_abort(
      "`path` column not found. File paths are required. Try {.fun get_pictures}."
    )
  }

  # data <- get_pictures(demo_pictures())

  metadata <- exiftoolr::exif_read(data$path)

  metadata <- metadata |>
    dplyr::as_tibble()

  coords <- metadata |>
    dplyr::select(
      path = SourceFile,
      date = DateTimeOriginal,
      lat = GPSLatitude,
      lon = GPSLongitude
    ) |>
    dplyr::arrange(dplyr::desc(date)) |>
    dplyr::as_tibble()

  no_coords <- coords |>
    dplyr::filter(is.na(lat) | is.na(lon))

  if (nrow(no_coords) > 0) {
    cli::cli_alert_warning(
      "Pictures without GPS data found: {nrow(no_coords)} picture{?/s}"
    )
  }

  return(coords)
}
extract_gps_data <- function(data) {
  if (!"path" %in% names(data)) {
    cli::cli_abort(
      "`path` column not found. File paths are required. Try {.fun get_pictures}."
    )
  }

  # data <- get_pictures(demo_pictures())

  metadata <- exiftoolr::exif_read(data$path)

  metadata <- metadata |>
    dplyr::as_tibble()

  coords <- metadata |>
    dplyr::select(
      path = SourceFile,
      date = DateTimeOriginal,
      lat = GPSLatitude,
      lon = GPSLongitude
    ) |>
    dplyr::arrange(dplyr::desc(date)) |>
    dplyr::as_tibble()

  no_coords <- coords |>
    dplyr::filter(is.na(lat) | is.na(lon))

  if (nrow(no_coords) > 0) {
    cli::cli_alert_warning(
      "Pictures without GPS data found: {nrow(no_coords)} picture{?/s}"
    )
  }

  # puntos <- puntos |>
  #   st_as_sf(coords = c("lon", "lat"), crs = 4326)
  return(coords)
}
