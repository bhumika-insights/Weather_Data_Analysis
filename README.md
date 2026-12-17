
# Weather Data Analysis

A beginner-level data analytics project exploring hourly weather forecast data for Coimbatore, Tamil Nadu.

## Project Overview

This project analyzes seven days of hourly weather forecast data (6–12 December 2026) using Excel, MySQL, and Power BI.

The objective is to practice data cleaning, SQL analysis, and data visualization.

## Tools Used

- Microsoft Excel – Data cleaning and validation
- MySQL Workbench – Data analysis using SQL
- Microsoft Power BI – Dashboard creation

## Dataset

Source: Open-Meteo API

- Total records: 168
- Duration: 7 days
- Location: Coimbatore, Tamil Nadu
- Variables: Datetime, Temperature, Humidity, Rainfall, Wind Speed

Note: This dataset contains forecast data, not actual historical weather observations.

## Data Cleaning

- Checked for missing values.
- Checked for duplicate timestamps.
- Corrected data types.
- Converted timestamp values.
- Validated numerical data.

## SQL Analysis

Performed analysis using:

- Aggregate functions (AVG, MIN, MAX, SUM)
- GROUP BY and ORDER BY
- CASE statements
- HAVING clauses
- Subqueries
- Rainfall and temperature comparisons

## Key Findings

- Average temperature: 24.39°C
- Average humidity: 66.15%
- Total forecast rainfall: 0.30 mm
- Maximum wind speed: 17.1 km/h
- Three hourly records showed rainfall of 0.1 mm.

## Power BI Dashboard
![Coimbatore Weather Dashboard](dashboard.png)

The dashboard contains:

- Average temperature KPI
- Average humidity KPI
- Total rainfall KPI
- Temperature trend
- Humidity trend
- Wind speed trend
- Hourly rainfall visualization

## Project Structure

- coimbatore_weather_raw.csv
- coimbatore_weather_cleaned.csv
- SQL/weather_analysis_queries.sql
- Coimbatore_Weather_Analysis.pbix
- README.md

## Conclusion

This project helped me understand the end-to-end data analytics workflow, from data cleaning and SQL querying to dashboard development.
