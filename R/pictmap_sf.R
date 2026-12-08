pictmap_sf <- function(
  data,
  coordinate_system = 4326
) {
  data |>
    st_as_sf(coords = c("lon", "lat"), crs = coordinate_system)
}
