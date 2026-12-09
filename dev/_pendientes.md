Funciones:
- [x] encontrar imágenes en una carpeta y subcarpetas
- [x] crear dataframe con coordenadas de imágenes
- crear mapa con ese dataframe

Problema: popups sin fotos
- [ ] Los popups del mapa no muestran las fotos aunque las rutas existan. `<img src="/Users/...">` no carga en el Viewer (servido por http) ni en un HTML guardado, porque el navegador no accede a archivos locales.
- [ ] Descartado como solución principal: incrustar base64 (HTML muy pesado).
- [ ] Solución propuesta: adjuntar las fotos al mapa con `htmltools::htmlDependency(src = dirname(path), all_files = TRUE)`, de modo que se copien junto al HTML (como `fotos/` + `resources:` en el blog `paisajes`).
- [ ] El prefijo de la carpeta varía según el contexto (`lib/` en el Viewer, `<nombre>_files/` con `saveWidget()`, `site_libs/` en Quarto), así que no se puede fijar en R. Usar `<img data-pictmap="archivo.jpg">` en el popup y un JS mínimo (vía `htmlwidgets::onRender`, como `popup.js` del blog) que calcule la carpeta real desde la URL de su `<script>` y complete el `src` al abrir el popup.
- [ ] Crear función del paquete (p. ej. `add_pictures_map()`) que haga esto, y evaluar reducir el tamaño de las fotos (magick) al copiarlas.
