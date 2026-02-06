# 🌍 Global COVID-19 Data Analysis & Interactive Dashboard (R)

## 📌 Project Overview

This project presents a complete end-to-end data analysis of global COVID-19 trends using R.  
It includes data cleaning, exploratory data analysis (EDA), statistical insights, professional visualizations using ggplot2, and an interactive Shiny dashboard.

The goal of this project is to analyze global pandemic patterns, compare country-level impacts, and demonstrate real-world data analysis skills using industry best practices.

---

## 🎯 Objectives

- Load and preprocess real-world COVID-19 dataset
- Perform structured data cleaning
- Conduct exploratory data analysis (EDA)
- Generate professional visualizations
- Extract statistical insights
- Build an interactive Shiny dashboard
- Deploy project to GitHub following best practices

---
📂 Project Structure
global-covid19-analysis/
│
├── app.R # Shiny dashboard
├── README.md # Project documentation
├── global-covid19-analysis.Rproj
│
├── data/
│ └── owid-covid-data.csv # Raw dataset
│
├── scripts/
│ ├── 01_data_loading.R
│ ├── 02_data_cleaning.R
│ ├── 03_eda.R
│ ├── 04_visualization.R
│ └── 05_statistical_analysis.R
│
├── outputs/
│ ├── plots/
│ └── screenshots/
│
└── renv.lock



---

## 📊 Dataset

- Source: Our World in Data
- Format: CSV
- Observations: ~44,000+
- Variables: 40+
- Coverage: Global country-level daily COVID-19 statistics

Key Variables Used:
- location
- continent
- date
- new_cases
- new_deaths
- total_cases
- total_deaths
- cases_per_million
- deaths_per_million

---

## 🧹 Data Cleaning & Preprocessing

Key steps performed:

- Removed aggregate continent-level records
- Converted date column to proper Date format
- Handled missing values
- Standardized column names using `janitor`
- Created derived metrics (cases per million, growth rates)

---

## 📈 Exploratory Data Analysis (EDA)

The EDA phase included:

- Global daily case trends
- Global death trends
- Top 10 countries by total cases
- Top 10 countries by cases per million
- Continent-level comparisons
- Monthly growth rate analysis

---

## 📊 Statistical Insights

- COVID-19 cases followed wave-like global patterns.
- Death trends strongly correlated with case trends (lag observed).
- Population-adjusted metrics significantly changed country rankings.
- Large disparities observed across continents.

---

## 📊 Key Visualizations

- Global daily case time-series (ggplot2)
- Country comparison bar charts
- Per-million normalization charts
- Monthly growth rate trends

All visualizations follow professional design principles:
- Clean themes
- Clear labeling
- Meaningful titles
- Minimal clutter

---

## 💻 Shiny Dashboard

An interactive dashboard was built using R Shiny.

Features:
- Country selection dropdown
- Date range filter
- Dynamic time-series visualization
- Interactive exploration of daily new cases

To run locally:

```r
shiny::runApp()
🛠 Technologies Used

R

tidyverse

ggplot2

lubridate

janitor

Shiny

Git & GitHub

📌 Skills Demonstrated

Data Cleaning & Wrangling

Exploratory Data Analysis

Statistical Thinking

Data Visualization

Dashboard Development

Git Version Control

Project Structuring & Documentation

🚀 How to Reproduce

Clone the repository

Open global-covid19-analysis.Rproj

Install required packages

Run scripts in order

Run app.R to launch dashboard

👩‍💻 Author

Bushra Baloch
Aspiring Data Analyst | R & Shiny Developer

