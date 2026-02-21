library(shiny)

ui <- fluidPage(
  titlePanel("K-means Clustering (Package App)"),
  sidebarLayout(
    sidebarPanel(
      sliderInput("k", "Number of clusters (k):", min = 2, max = 10, value = 3),
      selectInput("xvar", "Choose X variable:", choices = names(iris)[1:4], selected = "Sepal.Length"),
      selectInput("yvar", "Choose Y variable:", choices = names(iris)[1:4], selected = "Sepal.Width")
    ),
    mainPanel(
      plotOutput("cluster_plot"),
      tableOutput("centers")
    )
  )
)

server <- function(input, output, session) {

  dat <- reactive({
    iris[, c(input$xvar, input$yvar)]
  })

  fit <- reactive({
    hw5.2kmeans::kmeans_fit(dat(), k = input$k, nstart = 25, seed = 1)
  })

  output$cluster_plot <- renderPlot({
    hw5.2kmeans::kmeans_plot(dat(), fit())
    title(main = paste("k-means with k =", input$k))
  })

  output$centers <- renderTable({
    fit()$centers
  }, rownames = TRUE)

}

shinyApp(ui = ui, server = server)

