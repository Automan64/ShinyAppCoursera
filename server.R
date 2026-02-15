library(shiny)
library(DT)
library(plotly)

gen_myplot <- function(data, x_var, y_var, type, verbose=FALSE){
    if(verbose){
        print(str(data))
        print(x_var)
        print(y_var)
    }
    if(type=='scatter'){
        gen_myplot_scatter(data, x_var, y_var)
    }else{
        gen_myplot_histogram(data, x_var, y_var)
    }
}

gen_myplot_scatter <- function(data, x_var, y_var){
    plot_ly() %>%
        add_trace(x=data[,x_var],
                  y=data[,y_var],
                  color=data[,"Species"],
                  type='scatter', mode='markers') %>%
        layout(title = 'Scatter Plot',
               yaxis = list(title=y_var, zeroline = FALSE),
               xaxis = list(title=x_var, zeroline = FALSE))
}

gen_myplot_histogram <- function(data, x_var, y_var){
    p1 <- plot_ly() %>%
        add_trace(x=data[,x_var],
                  color =data[,"Species"],
                  legendgroup=data[,"Species"],
                  type = "histogram") %>%
        layout(xaxis=list(title=x_var), barmode = "stack")
    p2 <- plot_ly() %>%
        add_trace(x=data[,y_var],
                  color=data[,"Species"],
                  legendgroup=data[,"Species"], showlegend=F,
                  type = "histogram") %>%
        layout(xaxis=list(title=y_var), barmode = "stack")
    subplot(p1,p2, nrows=1, shareX = T, shareY = F) %>% layout(title='Histogram Plot')
}

gen_mytable <- function(data, x_var, y_var, verbose=FALSE){
    if(verbose){
        print(str(data))
        print(x_var)
        print(y_var)
    }
    datatable(data) %>% formatStyle(
        x_var,
        backgroundColor = 'lightblue'
    )
}

#' The application server-side
#'
#' @param input,output,session Internal parameters for {shiny}.
#'     DO NOT REMOVE.
#' @import shiny DT plotly
#' @noRd
#' 
#' 
server <- function(input, output, session) {
    
    output$mytable <- renderDT({
        dt <- iris
        x_var <- input$x
        y_var <- input$y
        gen_mytable(dt,x_var,y_var)
    })
    
    output$myplot <- renderPlotly({
        dt <- iris
        x_var <- input$x
        y_var <- input$y
        type  <- input$plot_type
        gen_myplot(dt,x_var,y_var, type)
    })
    
}
