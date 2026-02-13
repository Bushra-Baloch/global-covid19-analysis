library(shiny)
library(shinydashboard)
library(tidyverse)
library(plotly)
library(lubridate)
library(janitor)

covid_data <- read_csv("data/owid-covid-data.csv") %>%
  clean_names() %>%
  filter(!is.na(continent)) %>%
  mutate(date = ymd(date))

