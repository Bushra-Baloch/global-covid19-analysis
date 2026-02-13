# Load global files
source("R/global.R")
source("R/helpers.R")

# ----------------------------
# UI
# ----------------------------

ui <- dashboardPage(
  
  skin = "blue",
  
  dashboardHeader(
    title = "Global COVID-19 Analytics"
  ),
  
  dashboardSidebar(
    
    sidebarMenu(
      menuItem("Overview", tabName = "overview", icon = icon("chart-line")),
      menuItem("Trends", tabName = "trends", icon = icon("globe"))
    ),
    
    br(),
    
    selectInput(
      "country",
      "Select Country",
      choices = sort(unique(covid_data$location)),
      selected = "India"
    )
  ),
  
  dashboardBody(
    
    tabItems(
      
      # ----------------------------
      # OVERVIEW TAB
      # ----------------------------
      tabItem(
        tabName = "overview",
        
        fluidRow(
          valueBoxOutput("total_cases"),
          valueBoxOutput("total_deaths"),
          valueBoxOutput("total_vaccinations")
        ),
        
        fluidRow(
          box(
            title = "Daily New Cases",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            plotlyOutput("cases_plot")
          )
        )
      ),
      
      # ----------------------------
      # TRENDS TAB
      # ----------------------------
      tabItem(
        tabName = "trends",
        
        fluidRow(
          box(
            title = "Daily New Deaths",
            status = "danger",
            solidHeader = TRUE,
            width = 12,
            plotlyOutput("deaths_plot")
          )
        )
      )
    )
  )
)

# ----------------------------
# SERVER
# ----------------------------

server <- function(input, output, session) {
  
  # Reactive dataset filtered by country
  filtered_data <- reactive({
    covid_data %>%
      filter(location == input$country)
  })
  
  # ----------------------------
  # KPI CARDS
  # ----------------------------
  
  output$total_cases <- renderValueBox({
    
    total <- max(filtered_data()$total_cases, na.rm = TRUE)
    
    valueBox(
      value = format(round(total), big.mark = ","),
      subtitle = "Total Cases",
      icon = icon("virus"),
      color = "blue"
    )
  })
  
  output$total_deaths <- renderValueBox({
    
    total <- max(filtered_data()$total_deaths, na.rm = TRUE)
    
    valueBox(
      value = format(round(total), big.mark = ","),
      subtitle = "Total Deaths",
      icon = icon("skull-crossbones"),
      color = "red"
    )
  })
  
  output$total_vaccinations <- renderValueBox({
    
    total <- max(filtered_data()$total_vaccinations, na.rm = TRUE)
    
    valueBox(
      value = format(round(total), big.mark = ","),
      subtitle = "Total Vaccinations",
      icon = icon("syringe"),
      color = "green"
    )
  })
  
  # ----------------------------
  # INTERACTIVE PLOTS
  # ----------------------------
  
  output$cases_plot <- renderPlotly({
    
    p <- ggplot(filtered_data(), aes(x = date, y = new_cases)) +
      geom_line(color = "#2C7BE5", linewidth = 1) +
      theme_minimal() +
      labs(
        title = paste("Daily New Cases -", input$country),
        x = "Date",
        y = "New Cases"
      )
    
    ggplotly(p)
  })
  
  output$deaths_plot <- renderPlotly({
    
    p <- ggplot(filtered_data(), aes(x = date, y = new_deaths)) +
      geom_line(color = "red", linewidth = 1) +
      theme_minimal() +
      labs(
        title = paste("Daily New Deaths -", input$country),
        x = "Date",
        y = "New Deaths"
      )
    
    ggplotly(p)
  })
}

# Run App
shinyApp(ui, server)


