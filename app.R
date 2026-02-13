# Load global files
source("R/global.R")
source("R/helpers.R")

ui <- fluidPage(
  
  titlePanel("COVID-19 Advanced Dashboard"),
  
  sidebarLayout(
    
    sidebarPanel(
      selectInput(
        "country",
        "Select Country",
        choices = sort(unique(covid_data$location)),
        selected = "India"
      )
    ),
    
    mainPanel(
      plotOutput("cases_plot")
    )
  )
)

server <- function(input, output, session) {
  
  output$cases_plot <- renderPlot({
    
    covid_data %>%
      filter(location == input$country) %>%
      ggplot(aes(date, new_cases)) +
      geom_line(color = "#2C7BE5", size = 1) +
      theme_minimal() +
      labs(
        title = paste("Daily New Cases -", input$country),
        x = "Date",
        y = "New Cases"
      )
    
  })
}

shinyApp(ui, server)
