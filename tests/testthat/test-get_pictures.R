test_that("get files from demo folder", {
  expect_equal(
    nrow(get_pictures(demo_pictures())),
    4
  )
})
