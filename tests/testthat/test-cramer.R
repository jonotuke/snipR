test_that("cramer args", {
  expect_error(
    get_cramer(penguins |> select(where(is.numeric)))
  )
})

test_that("cramer values", {
  expect_snapshot(get_cramer(penguins))
})
