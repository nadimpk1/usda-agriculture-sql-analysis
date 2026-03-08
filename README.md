# USDA Agricultural Production Analysis (SQL)

## Project Overview

This project analyzes agricultural production data derived from the
United States Department of Agriculture (USDA) dataset.

The objective is to generate insights about commodity production
across U.S. states to support planning and decision-making.

The analysis focuses on identifying production levels, trends,
and relationships between multiple agricultural commodities.

---

## Dataset

The dataset contains agricultural production data across multiple
U.S. states and years.

Tables included in the dataset:

- milk_production
- cheese_production
- coffee_production
- honey_production
- yogurt_production
- egg_production
- state_lookup

Each production table contains the following key fields:

- **Year** – Production year  
- **Period** – Time period (e.g., APR)  
- **State_ANSI** – Unique state identifier code  
- **Value** – Production value  

The **state_lookup** table maps ANSI codes to state names.

---

## Business Questions Answered

The SQL analysis addresses the following questions:

1. What was the total milk production for 2023?
2. Which states had cheese production greater than 100 million in April 2023?
3. What was the total coffee production in 2011?
4. What was the average honey production in 2022?
5. What are the ANSI codes for all U.S. states?
6. Which states produced cheese in April 2023, including those with missing values?
7. What was the total yogurt production in 2022 for states that also produced cheese in 2023?
8. Which states had no milk production reported in 2023?
9. Did Delaware produce cheese in April 2023?
10. What is the average coffee production for years where honey production exceeded 1 million?

---

## SQL Skills Demonstrated

This project demonstrates the following SQL concepts:

- Data retrieval using **SELECT**
- Aggregation using **SUM** and **AVG**
- Data filtering
- **JOIN operations**
- **LEFT JOIN** for missing data analysis
- **Subqueries**
- Multi-table analysis

---

## Tools Used

- SQL (SQLite dialect)
- GitHub for version control and project sharing

---

## Example Query

Example SQL query used in the analysis:

```sql
SELECT SUM(Value) AS total_milk_production_2023
FROM milk_production
WHERE Year = 2023;
```

---

## Key Insights

Several insights were derived from the analysis of the agricultural production dataset:

- A small group of states accounts for a significant portion of cheese production, making them key regions for dairy industry focus.
- Some states reported no milk production data in 2023, which may indicate either limited production or missing reporting.
- Production levels across commodities can vary significantly by state and year, highlighting the importance of regional agricultural planning.
- Cross-commodity analysis (such as yogurt and cheese production) helps identify states with strong dairy industry activity.
- Production trends across multiple years provide useful indicators for supply planning and policy decisions.

---

## Data Source

The dataset used in this project is derived from agricultural production data from the United States Department of Agriculture (USDA).

It includes production values across multiple U.S. states and years for several agricultural commodities such as milk, cheese, honey, coffee, yogurt, and eggs.

The dataset was used for analytical training purposes to practice SQL querying and data analysis techniques.

---

## Course Context

This project was completed as part of the **SQL for Data Science** course offered by the University of California, Davis on Coursera.

The objective of the assignment was to analyze agricultural production data using SQL queries and generate insights to support decision-making.

---

## Author

Nadim Abdu Nassar

Business Analyst | SQL | Excel | Power BI

GitHub: https://github.com/nadimpk1
