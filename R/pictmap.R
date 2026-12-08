pictmap <- function(
  data,
  map_style = "voyager",
  attribution_control = FALSE
  # name_column
) {
  # if not sf, then get centroid and center map

  base_map <- mapgl::maplibre(
    style = mapgl::carto_style(map_style),
    bounds = data,
    zoom = 10,
    minZoom = 7,
    attributionControl = attribution_control
  )

  # base_map

  # data_3 |>
  #   pull(path)

  data_popup <- data |>
    mutate(
      popup_html = glue::glue(
        '<div style="text-align: center;">
       <p style="margin-top:0;margin-bottom: 4px !important;font-size:120%;max-width:230px;">{place}</p>
       <img src="{path}" class="lightbox" width="200px" style="border-radius: 4px; margin: 4px 4px; max-height: 300px;">
       </div>'
      )
    )

  popup_map <- base_map |>
    add_markers(
      data = data_popup,
      color = "#18856c",
      popup = "popup_html",
      scale = 0.7
    )

  return(popup_map)
}
