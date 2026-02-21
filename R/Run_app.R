#' Run the bundled Shiny app
#'
#' Launches the Shiny app stored in inst/shiny/app.
#'
#' @return Runs a Shiny app.
#' @export
run_app <- function() {
  app_dir <- system.file("shiny", "app", package = "hw5.2kmeans")
  if (app_dir == "") stop("Could not find Shiny app directory. Check inst/shiny/app/app.R exists.")
  shiny::runApp(app_dir, display.mode = "normal")
}
