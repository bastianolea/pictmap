get_pictures <- function(path) {
  # fotos nuevas por procesar (solo imágenes, ignorar .DS_Store y similares)
  imagenes <- fs::dir_info(path) |>
    dplyr::filter(
      fs::path_ext(path) %in% c("jpg", "jpeg", "png", "heic", "tif", "tiff")
    )
}
