#' Plot k-means result
#'
#' Scatter plot of the two variables colored by assigned cluster with centers marked.
#'
#' @param dat A 2-column numeric data.frame/matrix.
#' @param fit A kmeans object.
#'
#' @return Invisibly returns NULL.
#' @export
kmeans_plot <- function(dat, fit) {
  dat <- as.data.frame(dat)

  if (ncol(dat) != 2) stop("dat must have exactly 2 columns.")
  if (!all(vapply(dat, is.numeric, logical(1)))) stop("Both columns must be numeric.")

  plot(dat[[1]], dat[[2]], col = fit$cluster, pch = 19,
       xlab = names(dat)[1], ylab = names(dat)[2])
  points(fit$centers[, 1], fit$centers[, 2], pch = 4, cex = 2, lwd = 2)
  invisible(NULL)
}
