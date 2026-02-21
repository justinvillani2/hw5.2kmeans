test_that("kmeans_fit returns a kmeans object with k clusters", {
  dat <- iris[, c("Sepal.Length", "Sepal.Width")]
  fit <- kmeans_fit(dat, k = 3, nstart = 5, seed = 1)

  expect_s3_class(fit, "kmeans")
  expect_equal(length(unique(fit$cluster)), 3)
})

test_that("kmeans_plot runs without error", {
  dat <- iris[, c("Sepal.Length", "Sepal.Width")]
  fit <- kmeans_fit(dat, k = 3, nstart = 5, seed = 1)

  expect_error(kmeans_plot(dat, fit), NA)
})
