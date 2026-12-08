test_that("GPS data returns all files", {
  data <- pictmap_pics(demo_pictures())
  expect_equal(
    nrow(pictmap_gps(data)),
    nrow(data)
  )
})
