source("R/global.R")

ui <- dashboardPage(
  
  skin = "blue",
  
  dashboardHeader(title = "Global COVID-19 Analytics"),
  
  dashboardSidebar(
    
    sidebarMenu(
      menuItem("Overview", tabName = "overview", icon = icon("chart-line")),
      menuItem("Trends", tabName = "trends", icon = icon("globe")),
      menuItem("Download", tabName = "download", icon = icon("download"))
    ),
    
    br(),
    
    selectInput(
      "country",
      "Select Country",
      choices = sort(unique(covid_data$location)),
      selected = "India"
    ),
    
    dateRangeInput(
      "date_range",
      "Select Date Range",
      start = min(covid_data$date, na.rm = TRUE),
      end = max(covid_data$date, na.rm = TRUE)
    ),
    
    checkboxInput("per_million", "Show Per Million", FALSE)
  ),
  
  dashboardBody(
    
    tabItems(
      
      # ----------------- OVERVIEW TAB -----------------
      tabItem(
        tabName = "overview",
        
        fluidRow(
          valueBoxOutput("total_cases"),
          valueBoxOutput("total_deaths"),
          valueBoxOutput("total_vaccinations"),
          valueBoxOutput("growth_rate")
        ),
        
        fluidRow(
          box(
            title = "Daily Cases (7-Day Moving Average)",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            plotlyOutput("cases_plot")
          )
        )
      ),
      
      # ----------------- TRENDS TAB -----------------
      tabItem(
        tabName = "trends",
        
        fluidRow(
          box(
            title = "Daily Deaths (7-Day Moving Average)",
            status = "danger",
            solidHeader = TRUE,
            width = 12,
            plotlyOutput("deaths_plot")
          )
        )
      ),
      
      # ----------------- DOWNLOAD TAB -----------------
      tabItem(
        tabName = "download",
        
        fluidRow(
          box(
            title = "Download Filtered Data",
            status = "success",
            solidHeader = TRUE,
            width = 12,
            downloadButton("download_data", "Download CSV")
          )
        )
      )
    )
  )
)

server <- function(input, output, session) {
  
  filtered_data <- reactive({
    covid_data %>%
      filter(
        location == input$country,
        date >= input$date_range[1],
        date <= input$date_range[2]
      )
  })
  
  # -------- KPI Boxes --------
  
  output$total_cases <- renderValueBox({
    total <- max(filtered_data()$total_cases, na.rm = TRUE)
    valueBox(format(round(total), big.mark=","), "Total Cases", icon=icon("virus"), color="blue")
  })
  
  output$total_deaths <- renderValueBox({
    total <- max(filtered_data()$total_deaths, na.rm = TRUE)
    valueBox(format(round(total), big.mark=","), "Total Deaths", icon=icon("skull-crossbones"), color="red")
  })
  
  output$total_vaccinations <- renderValueBox({
    total <- max(filtered_data()$total_vaccinations, na.rm = TRUE)
    valueBox(format(round(total), big.mark=","), "Total Vaccinations", icon=icon("syringe"), color="green")
  })
  
  output$growth_rate <- renderValueBox({
    data <- filtered_data()
    if(nrow(data) > 30) {
      recent <- tail(data$total_cases, 1)
      past <- tail(data$total_cases, 31)[1]
      growth <- ((recent - past) / past) * 100
    } else { growth <- NA }
    
    valueBox(
      ifelse(is.na(growth), "N/A", paste0(round(growth,2),"%")),
      "30-Day Growth",
      icon=icon("arrow-up"),
      color="yellow"
    )
  })
  
  # -------- CASES PLOT --------
  
  output$cases_plot <- renderPlotly({
    
    data <- filtered_data()
    
    y_var <- if(input$per_million) "cases_per_million" else "cases_ma7"
    
    p <- ggplot(data, aes(x=date, y=.data[[y_var]])) +
      geom_line(color="#2C7BE5", linewidth=1) +
      theme_minimal() +
      labs(
        title=paste("Cases Trend -", input$country),
        x="Date",
        y=ifelse(input$per_million, "Cases per Million", "7-Day Avg Cases")
      )
    
    ggplotly(p)
  })
  
  # -------- DEATHS PLOT --------
  
  output$deaths_plot <- renderPlotly({
    
    data <- filtered_data()
    
    p <- ggplot(data, aes(x=date, y=deaths_ma7)) +
      geom_line(color="red", linewidth=1) +
      theme_minimal() +
      labs(title=paste("Deaths Trend -", input$country))
    
    ggplotly(p)
  })
  
  # -------- DOWNLOAD --------
  
  output$download_data <- downloadHandler(
    filename = function() {
      paste("covid_data_", input$country, ".csv", sep="")
    },
    content = function(file) {
      write.csv(filtered_data(), file, row.names=FALSE)
    }
  )
}

shinyApp(ui, server)


