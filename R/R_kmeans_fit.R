#' Fit k-means clustering
#'
#' Runs k-means clustering on a 2-column numeric data frame (or two numeric vectors).
#'
#' @param x Numeric vector OR a data.frame/matrix with 2 numeric columns.
#' @param y Numeric vector (only used if x is a vector).
#' @param k Number of clusters.
#' @param nstart Number of random starts.
#' @param seed Optional integer seed.
#'
#' @return A stats::kmeans object.
#' @export
kmeans_fit <- function(x, y = NULL, k = 3, nstart = 25, seed = NULL) {
  if (!is.null(seed)) set.seed(seed)

  dat <- if (is.null(y)) {
    as.data.frame(x)
  } else {
    data.frame(x = x, y = y)
  }

  if (ncol(dat) != 2) stop("Input must have exactly 2 columns (x and y).")
  if (!all(vapply(dat, is.numeric, logical(1)))) stop("Both columns must be numeric.")
  if (k < 1) stop("k must be >= 1.")

  stats::kmeans(dat, centers = k, nstart = nstart)
}
