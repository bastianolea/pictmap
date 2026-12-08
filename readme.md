

# `pictmap` <a href="https://bastianolea.github.io/pictmap/"><img src="man/figures/logo.png" align="right" height="180" alt="territorial website" /></a>

R package to easily create an interactive `mapgl` map from a bunch of
pictures with GPS data.

Use this package to add interactive maps from your pictures for your
blog or personal projects! For example, check this blog post by me about
landscapes, or this post abouts weird places I’ve found epxloring.

Simply save your pictures in a folder, then point `function()` to that
folder, and `pictmap` produces an interactive map.

Inside, `pictmap` reads the EXIF data of your pictures to extract GPS
coordinates in order to locate pictures in the map.

The resulting map is a `mapgl` object that can be further customized,
for example, adding GPX routes or lines, plotting data in the map, etc!
