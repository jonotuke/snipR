test_that("plot_pv args", {
  expect_error(plot_pv('f', 2, dof = 10))
  expect_error(plot_pv('t', "2", dof = 10))
})
