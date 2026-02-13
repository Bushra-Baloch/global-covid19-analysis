library(shiny)
library(shinydashboard)
library(tidyverse)
library(plotly)
library(lubridate)
library(janitor)

# Load and prepare data
covid_data <- read_csv("data/owid-covid-data.csv") %>%
  clean_names() %>%
  filter(!is.na(continent)) %>%
  mutate(
    date = ymd(date),
    cases_ma7 = zoo::rollmean(new_cases, 7, fill = NA, align = "right"),
    deaths_ma7 = zoo::rollmean(new_deaths, 7, fill = NA, align = "right")
  )

