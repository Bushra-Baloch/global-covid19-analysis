source("R/global.R")

ui <- dashboardPage(
  dashboardHeader(title = "COVID Dashboard"),
  
  dashboardSidebar(
    selectInput(
      "country",
      "Select Country",
      choices = sort(unique(covid_data$location)),
      selected = "India"
    )
  ),
  
  dashboardBody(
    
    fluidRow(
      valueBoxOutput("total_cases"),
      valueBoxOutput("total_deaths")
    ),
    
    fluidRow(
      plotlyOutput("cases_plot")
    )
  )
)

server <- function(input, output, session) {
  
  filtered_data <- reactive({
    covid_data %>%
      filter(location == input$country)
  })
  
  output$total_cases <- renderValueBox({
    valueBox(
      format(max(filtered_data()$total_cases, na.rm = TRUE), big.mark = ","),
      "Total Cases",
      color = "blue"
    )
  })
  
  output$total_deaths <- renderValueBox({
    valueBox(
      format(max(filtered_data()$total_deaths, na.rm = TRUE), big.mark = ","),
      "Total Deaths",
      color = "red"
    )
  })
  
  output$cases_plot <- renderPlotly({
    p <- ggplot(filtered_data(), aes(date, new_cases)) +
      geom_line(color = "#2C7BE5", linewidth = 1) +
      theme_minimal()
    
    ggplotly(p)
  })
}

shinyApp(ui, server)


