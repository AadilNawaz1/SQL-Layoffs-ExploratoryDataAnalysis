# 📊 SQL Exploratory Data Analysis – Global Layoffs Dataset

## Project Overview
This project performs Exploratory Data Analysis (EDA) on a global layoffs dataset using SQL.  
The objective is to analyze layoff trends across companies, industries, countries, and time periods, and extract meaningful business insights using advanced SQL techniques.

This project demonstrates practical SQL skills required for Data Analyst roles.

---

## Tools & Technologies
- MySQL
- SQL (CTEs, Window Functions, Aggregations)
- MySQL Workbench

---

## Dataset Description
The dataset includes the following attributes:

- Company
- Industry
- Country
- Total Employees Laid Off
- Percentage Laid Off
- Funds Raised (Millions)
- Date
- Company Stage

---

## Analysis Performed

### 1 Maximum Layoffs Analysis
- Identified the highest number of employees laid off in a single day.
- Found companies that laid off 100% of their workforce.

### 2 Company-Level Analysis
- Total layoffs per company.
- Year-wise layoffs per company.
- Top 5 companies per year using `DENSE_RANK()`.

### 3 Industry & Country Analysis
- Total layoffs by industry.
- Total layoffs by country.

### 4 Time-Based Trend Analysis
- Year-wise layoffs.
- Month-wise layoffs.
- Rolling monthly totals using `SUM() OVER()`.
- Cumulative yearly layoffs using CTEs and window functions.

---

## SQL Concepts Demonstrated

- GROUP BY
- ORDER BY
- Aggregate Functions (`SUM`, `MAX`, `MIN`)
- Date Functions
- SUBSTRING()
- Common Table Expressions (CTE)
- Window Functions:
  - `SUM() OVER()`
  - `DENSE_RANK()`
- Partitioning
- Rolling Calculations

---

## Key Insights

- Identified peak layoff periods across years.
- Highlighted companies with the largest single-day layoffs.
- Analyzed industry and country-level impact.
- Calculated cumulative and rolling layoff trends over time.

---

## Project Objective

The purpose of this project is to showcase:

- Strong SQL querying skills
- Analytical thinking
- Business insight generation
- Use of advanced SQL concepts in real-world datasets

---

## Author

**Aadil Nawaz**  
MSc Advanced Computer Science  
Aspiring Data Analyst | Machine Learning Engineer  
United Kingdom