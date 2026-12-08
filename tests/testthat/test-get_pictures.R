test_that("get files from demo folder", {
  expect_equal(
    nrow(pictmap_pics(demo_pictures())),
    4
  )
})
