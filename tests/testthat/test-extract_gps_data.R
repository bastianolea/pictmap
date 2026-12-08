test_that("GPS data returns all files", {
  data <- get_pictures(demo_pictures())
  expect_equal(
    nrow(extract_gps_data(data)),
    nrow(data)
  )
})
