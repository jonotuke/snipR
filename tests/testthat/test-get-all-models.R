test_that("get-all-models warnings", {
  expect_error(get_all_models("y", LETTERS[1:10]))
})
