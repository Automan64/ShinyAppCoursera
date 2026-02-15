library(shiny)
library(bslib)
library(DT)
library(plotly)

#' The application User-Interface
#'
#' @param request Internal parameter for `{shiny}`.
#'     DO NOT REMOVE.
#' @import shiny DT
#' @noRd
ui <- function(request) {
    page_navbar(title = "Graphic visualization for iris DB", 
                theme = bs_theme(preset = "cerulean"),
                sidebar = sidebar(title = "Select graph type", width = '15rem',
                         selectInput(inputId = "x", choices = c("Sepal.Length", "Sepal.Width", "Petal.Length", "Petal.Width"), label = "Variabile x", selected = "Petal.Lenght"),
                         selectInput(inputId = "y", choices = c("Sepal.Length", "Sepal.Width", "Petal.Length", "Petal.Width"), label = "Variabile y", selected = "Petal.Width"),
                         selectInput(inputId = "plot_type", label="Plot type", choices=c('scatter','histogram')),
                         tags$p(tags$strong("How to use:")),
                         tags$ul(
                             tags$li("Pick the X-axis variable from 'X variable'."),
                             tags$li("Pick the Y-axis variable from 'Y variable'."),
                             tags$li("Select a plot type in 'Plot type' (scatter or histogram)."),
                             tags$li("View the interactive chart and the data table in the 'View' tab.")
                         ),
                         tags$hr(),
                ),
                helpText(
                    "This app lets you explore the built-in 'iris' dataset through interactive plots.",
                    "Choose the variables for the X and Y axes and select the plot type."
                ),
                tags$hr(),
                nav_panel("View",
                          plotlyOutput(outputId = 'myplot'),            
                          DTOutput(outputId = 'mytable')
                )
    )
}
