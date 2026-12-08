#' Reverse geocode pictures to get place names
#'
#' Based on `lat` and `long` columns (obtained through the [pictmap_gps()] function), reverse geocodes pictures to get place names from Open Street Map's Nominatim service, using the `tidygeocoder` package.
#'
#' Please be aware that this function performs data requests to geocoding services, so be mindful when testing this function.
#'
#' @param data Dataframe with `lat` and `long` columns
#' @param zoom_level Default zoom level to get name from, defaults to 10.
#' @param remove_numbers Remove numbers from place names, such as street adresses. Defaults to TRUE.
#'
#' @returns Dataframe with place,city, country, etc. columns.
#' @export
#'
#' @examples
#' pictmap_pics(demo_pictures()) |> pictmap_gps() |> pictmap_geocode()
pictmap_geocode <- function(
  data,
  zoom_level = 10,
  remove_numbers = TRUE
) {
  # data <- pictmap_pics(demo_pictures()) |> pictmap_gps()

  # geocodificación inversa con OpenStreetMap (Nominatim)
  # zoom ~14 = nivel de localidad, para obtener la zona y no la calle/edificio
  geocoded <- data |>
    tidygeocoder::reverse_geocode(
      lat = lat,
      long = lon,
      method = "osm",
      full_results = TRUE,
      custom_query = list(zoom = zoom_level)
    )

  # nombre de zona: preferir el nombre del lugar más cercano (`name`); si falta,
  # coalescer campos de asentamiento de más a menos específico (sin usar la calle).
  variables <- c(
    "name",
    "hamlet",
    "isolated_dwelling",
    "village",
    "town",
    "suburb",
    "quarter",
    "neighbourhood",
    "city_district",
    "city",
    "municipality",
    "county",
    "province",
    "state",
    "country"
  )

  existing_variables <- intersect(variables, names(geocoded))

  data_place <- geocoded |>
    mutate(
      file = basename(path),
      place = dplyr::coalesce(!!!syms(existing_variables))
    ) |>
    select(
      path,
      file,
      date,
      lat,
      lon,
      place,
      address,
      city,
      county,
      state,
      country
    )

  if (remove_numbers) {
    data_place <- data_place |>
      # eliminar numeraciones de direcciones
      dplyr::mutate(
        dplyr::across(
          c(place, address),
          ~ stringr::str_replace_all(.x, ", \\d+, ", ", ")
        )
      )
  }

  # reportar fotos sin zona resuelta (para revisión manual)
  no_place <- data_place |> filter(is.na(place)) |> nrow()

  if (no_place > 0) {
    cli::cli_alert_warning(
      "{no_place} picture{?s} without identifiable location"
    )
  }

  return(data_place)
}
