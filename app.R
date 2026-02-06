# Install packages (run once)
install.packages(c("tidyverse", "lubridate", "janitor"))

# Load libraries (run every session)
library(tidyverse)
library(lubridate)
library(janitor)


covid_url <- "https://covid.ourworldindata.org/data/owid-covid-data.csv"

covid_raw <- read_csv(covid_url)
glimpse(covid_raw)

install.packages("dplyr")
colSums(is.na(covid_raw))


covid_url <- "https://www.kaggle.com/datasets/imdevskp/corona-virus-report"
covid_raw <- read_csv(covid_url)


install.packages("tidyverse")
library(tidyverse)


covid_raw <- read_csv("data/owid-covid-data.csv")

covid_clean <- covid_raw

library(tidyverse)
library(lubridate)
library(janitor)

covid_raw <- read_csv("data/owid-covid-data.csv")

list.files()

dir.create("data")

list.files()
list.files("data")

library(tidyverse)

covid_raw <- read_csv("data/owid-covid-data.csv")

glimpse(covid_raw)
covid_clean <- covid_clean %>%
  clean_names()

covid_clean <- covid_clean %>%
  filter(!is.na(continent))


covid_clean <- covid_clean %>%
  clean_names()


library(janitor)

install.packages("janitor")

covid_clean <- covid_raw

covid_clean <- covid_clean %>%
  clean_names()


covid_clean <- covid_clean %>%
  mutate(date = ymd(date)) %>%
  select(
    continent,
    location,
    date,
    population,
    total_cases,
    new_cases,
    total_deaths,
    new_deaths
  ) %>%
  mutate(
    new_cases  = replace_na(new_cases, 0),
    new_deaths = replace_na(new_deaths, 0),
    cases_per_million  = (total_cases / population) * 1e6,
    deaths_per_million = (total_deaths / population) * 1e6
  )
glimpse(covid_clean)

n_distinct(covid_clean$location)

global_daily <- covid_clean %>%
  group_by(date) %>%
  summarise(
    global_new_cases = sum(new_cases, na.rm = TRUE),
    global_new_deaths = sum(new_deaths, na.rm = TRUE)
  )




continent_summary <- covid_clean %>%
  group_by(continent) %>%
  summarise(
    total_cases = max(total_cases, na.rm = TRUE),
    total_deaths = max(total_deaths, na.rm = TRUE)
  )

library(ggplot2)

ggplot(global_daily, aes(x = date, y = global_new_cases)) +
  geom_line(color = "steelblue", linewidth = 0.7) +
  labs(
    title = "Global Daily New COVID-19 Cases",
    subtitle = "Worldwide reported cases over time",
    x = "Date",
    y = "Number of new cases",
    caption = "Source: Our World in Data"
  ) +
  theme_minimal()


ggplot(global_daily, aes(x = date, y = global_new_deaths)) +
  geom_line(color = "firebrick", linewidth = 0.7) +
  labs(
    title = "Global Daily New COVID-19 Deaths",
    subtitle = "Worldwide reported deaths over time",
    x = "Date",
    y = "Number of new deaths",
    caption = "Source: Our World in Data"
  ) +
  theme_minimal()


top_cases %>%
  ggplot(aes(x = reorder(location, total_cases), y = total_cases)) +
  geom_col(fill = "darkorange") +
  coord_flip() +
  labs(
    title = "Top 10 Countries by Total COVID-19 Cases",
    x = "Country",
    y = "Total cases",
    caption = "Source: Our World in Data"
  ) +
  theme_minimal()


top_cases_pm %>%
  ggplot(aes(x = reorder(location, cases_per_million),
             y = cases_per_million)) +
  geom_col(fill = "purple") +
  coord_flip() +
  labs(
    title = "Top 10 Countries by COVID-19 Cases per Million",
    x = "Country",
    y = "Cases per million people",
    caption = "Source: Our World in Data"
  ) +
  theme_minimal()

continent_plot <- covid_clean %>%
  group_by(continent) %>%
  summarise(
    total_cases = max(total_cases, na.rm = TRUE)
  )
ggplot(continent_plot,
       aes(x = reorder(continent, total_cases),
           y = total_cases)) +
  geom_col(fill = "seagreen") +
  coord_flip() +
  labs(
    title = "Total COVID-19 Cases by Continent",
    x = "Continent",
    y = "Total cases",
    caption = "Source: Our World in Data"
  ) +
  theme_minimal()


theme(
  plot.title = element_text(face = "bold", size = 14),
  axis.text = element_text(size = 10)
)
dir.create("outputs")
dir.create("outputs/plots")

global_cases_plot <- ggplot(global_daily, aes(x = date, y = global_new_cases)) +
  geom_line(color = "steelblue", linewidth = 0.7) +
  labs(
    title = "Global Daily New COVID-19 Cases",
    x = "Date",
    y = "New cases",
    caption = "Source: Our World in Data"
  ) +
  theme_minimal()
ggsave(
  filename = "outputs/plots/global_daily_cases.png",
  plot = global_cases_plot,
  width = 10,
  height = 6,
  dpi = 300
)
library(ggplot2)

ggplot(global_daily, aes(x = date, y = global_new_cases)) +
  geom_line(color = "steelblue", linewidth = 0.7) +
  labs(
    title = "Global Daily New COVID-19 Cases",
    subtitle = "Worldwide reported cases over time",
    x = "Date",
    y = "Number of new cases",
    caption = "Source: Our World in Data"
  ) +
  theme_minimal()


ggplot(global_daily, aes(x = date, y = global_new_deaths)) +
  geom_line(color = "firebrick", linewidth = 0.7) +
  labs(
    title = "Global Daily New COVID-19 Deaths",
    subtitle = "Worldwide reported deaths over time",
    x = "Date",
    y = "Number of new deaths",
    caption = "Source: Our World in Data"
  ) +
  theme_minimal()



top_cases_pm %>%
  ggplot(aes(x = reorder(location, cases_per_million),
             y = cases_per_million)) +
  geom_col(fill = "purple") +
  coord_flip() +
  labs(
    title = "Top 10 Countries by COVID-19 Cases per Million",
    x = "Country",
    y = "Cases per million people",
    caption = "Source: Our World in Data"
  ) +
  theme_minimal()


continent_plot <- covid_clean %>%
  group_by(continent) %>%
  summarise(
    total_cases = max(total_cases, na.rm = TRUE)
  )
ggplot(continent_plot,
       aes(x = reorder(continent, total_cases),
           y = total_cases)) +
  geom_col(fill = "seagreen") +
  coord_flip() +
  labs(
    title = "Total COVID-19 Cases by Continent",
    x = "Continent",
    y = "Total cases",
    caption = "Source: Our World in Data"
  ) +
  theme_minimal()


global_stats <- global_daily %>%
  summarise(
    avg_daily_cases = mean(global_new_cases, na.rm = TRUE),
    median_daily_cases = median(global_new_cases, na.rm = TRUE),
    max_daily_cases = max(global_new_cases, na.rm = TRUE),
    avg_daily_deaths = mean(global_new_deaths, na.rm = TRUE),
    max_daily_deaths = max(global_new_deaths, na.rm = TRUE)
  )

peak_cases <- global_daily %>%
  filter(global_new_cases == max(global_new_cases))

peak_deaths <- global_daily %>%
  filter(global_new_deaths == max(global_new_deaths))


country_stats <- covid_clean %>%
  group_by(location) %>%
  summarise(
    max_cases_pm = max(cases_per_million, na.rm = TRUE),
    max_deaths_pm = max(deaths_per_million, na.rm = TRUE)
  ) %>%
  arrange(desc(max_cases_pm))


continent_stats <- covid_clean %>%
  group_by(continent) %>%
  summarise(
    avg_cases_pm = mean(cases_per_million, na.rm = TRUE),
    avg_deaths_pm = mean(deaths_per_million, na.rm = TRUE)
  )


monthly_global <- global_daily %>%
  mutate(month = floor_date(date, "month")) %>%
  group_by(month) %>%
  summarise(monthly_cases = sum(global_new_cases))

monthly_global <- monthly_global %>%
  arrange(month) %>%
  mutate(
    growth_rate = (monthly_cases - lag(monthly_cases)) / lag(monthly_cases)
  )

correlation <- cor(
  global_daily$global_new_cases,
  global_daily$global_new_deaths,
  use = "complete.obs"
)
install.packages("shiny")
library(shiny)
library(tidyverse)

# Load cleaned data
covid_clean <- read_csv("data/owid-covid-data.csv") %>%
  janitor::clean_names() %>%
  filter(!is.na(continent)) %>%
  mutate(date = lubridate::ymd(date))


ui <- fluidPage(
  
  titlePanel("Global COVID-19 Dashboard"),
  
  sidebarLayout(
    
    sidebarPanel(
      selectInput(
        inputId = "country",
        label = "Select Country:",
        choices = sort(unique(covid_clean$location)),
        selected = "India"
      ),
      
      dateRangeInput(
        inputId = "date_range",
        label = "Select Date Range:",
        start = min(covid_clean$date),
        end = max(covid_clean$date)
      )
    ),
    
    mainPanel(
      plotOutput("cases_plot")
    )
  )
)
library(shiny)
library(tidyverse)
library(lubridate)
library(janitor)

library(shiny)
library(tidyverse)
library(lubridate)
library(janitor)

# Load data
covid_clean <- read_csv("data/owid-covid-data.csv") %>%
  clean_names() %>%
  filter(!is.na(continent)) %>%
  mutate(date = ymd(date))

# UI
ui <- fluidPage(
  titlePanel("Global COVID-19 Dashboard"),
  
  sidebarLayout(
    sidebarPanel(
      selectInput(
        inputId = "country",
        label = "Select Country:",
        choices = sort(unique(covid_clean$location)),
        selected = "India"
      ),
      
      dateRangeInput(
        inputId = "date_range",
        label = "Select Date Range:",
        start = min(covid_clean$date),
        end = max(covid_clean$date)
      )
    ),
    
    mainPanel(
      plotOutput("cases_plot")
    )
  )
)

# Server
server <- function(input, output) {
  
  filtered_data <- reactive({
    covid_clean %>%
      filter(
        location == input$country,
        date >= input$date_range[1],
        date <= input$date_range[2]
      )
  })
  
  output$cases_plot <- renderPlot({
    ggplot(filtered_data(), aes(x = date, y = new_cases)) +
      geom_line(color = "steelblue") +
      labs(
        title = paste("Daily New COVID-19 Cases -", input$country),
        x = "Date",
        y = "New Cases"
      ) +
      theme_minimal()
  })
}

# Run app
shinyApp(ui = ui, server = server)
rsconnect::setAccountInfo(
  name   = "bushrabaloch",
  token  = "2A5241D698057647D9C6927DFAD2A734",
  secret = "FRK/3c1a0JG4+g1KMMg2H/EzxT8DLVEvcCRL3Vin"
)
rsconnect::deployApp()


dir.create("scripts", showWarnings = FALSE)
dir.create("outputs", showWarnings = FALSE)
dir.create("outputs/plots", showWarnings = FALSE)
dir.create("outputs/screenshots", showWarnings = FALSE)
