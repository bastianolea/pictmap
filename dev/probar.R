library(mapgl)
library(sf)
library(dplyr)

path <- demo_pictures()
path <- "~/Downloads/Fotos/"

pictures <- pictmap_pics(path)

# exiftoolr::install_exiftool()
data_1 <- pictures |>
  pictmap_gps() |>
  filter_out(is.na(lat))

# optional
data_2 <- data_1 |> pictmap_geocode()

data_3 <- data_2 |> pictmap_sf()

# ver
pictmap(data_3)
