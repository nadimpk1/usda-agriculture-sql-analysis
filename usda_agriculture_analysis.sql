-- ================================================
-- USDA Agricultural Production Analysis
-- Author: Nadim Abdu Nassar
-- Tools: SQL
-- Dataset: USDA Agricultural Production Data
--
-- Objective:
-- Analyze agricultural production data across U.S. states
-- to generate insights useful for planning and decision-making.
--
-- Tables Used:
-- milk_production
-- cheese_production
-- coffee_production
-- honey_production
-- yogurt_production
-- state_lookup
-- ================================================



-- ==================================================
-- Question 1
-- What is the total milk production for 2023?
-- ==================================================

SELECT SUM(Value) AS total_milk_production_2023
FROM milk_production
WHERE Year = 2023;

-- Result:
-- 91812000000

-- Insight:
-- This represents the total milk production across all reporting states
-- for the year 2023. Tracking yearly totals helps identify overall
-- dairy production trends and supply capacity.



-- ==================================================
-- Question 2
-- Which states had cheese production greater than
-- 100 million in April 2023?
-- ==================================================

SELECT sl.State
FROM cheese_production cp
JOIN state_lookup sl
ON cp.State_ANSI = sl.State_ANSI
WHERE cp.Year = 2023
AND cp.Period = 'APR'
AND cp.Value > 100000000;

-- Result:
-- 13 states

-- Insight:
-- These states represent the highest cheese production regions.
-- Marketing and supply chain investments can focus on these areas.



-- ==================================================
-- Question 3
-- What is the total value of coffee production for 2011?
-- ==================================================

SELECT SUM(Value) AS total_coffee_production_2011
FROM coffee_production
WHERE Year = 2011;

-- Result:
-- 7600000

-- Insight:
-- Historical production data allows analysts to evaluate
-- trends in coffee production across years.



-- ==================================================
-- Question 4
-- What is the average honey production for 2022?
-- ==================================================

SELECT AVG(Value) AS avg_honey_production_2022
FROM honey_production
WHERE Year = 2022;

-- Result:
-- 3133275

-- Insight:
-- The average production helps identify typical output
-- levels across states and detect unusually high or low
-- production areas.



-- ==================================================
-- Question 5
-- List all states and their ANSI codes.
-- ==================================================

SELECT State, State_ANSI
FROM state_lookup;

-- Key Result:
-- Florida State_ANSI code = 12

-- Insight:
-- ANSI codes uniquely identify states across the dataset
-- and are used for joining production tables.



-- ==================================================
-- Question 6
-- List all states with their cheese production values,
-- including states that did not produce cheese
-- in April 2023.
-- ==================================================

SELECT sl.State, cp.Value
FROM state_lookup sl
LEFT JOIN cheese_production cp
ON sl.State_ANSI = cp.State_ANSI
AND cp.Year = 2023
AND cp.Period = 'APR';

-- Key Result:
-- New Jersey production = 4889000

-- Insight:
-- LEFT JOIN ensures all states appear even if
-- production data is missing.



-- ==================================================
-- Question 7
-- Total yogurt production for states in 2022
-- that also have cheese production data in 2023
-- ==================================================

SELECT SUM(yp.Value) AS total_yogurt_production
FROM yogurt_production yp
JOIN cheese_production cp
ON yp.State_ANSI = cp.State_ANSI
WHERE yp.Year = 2022
AND cp.Year = 2023;

-- Result:
-- 4684380000

-- Insight:
-- Identifies overlapping dairy production states
-- that may support integrated dairy supply chains.



-- ==================================================
-- Question 8
-- List states missing from milk production in 2023
-- ==================================================

SELECT s.State
FROM state_lookup s
LEFT JOIN milk_production m
ON s.State_ANSI = m.State_ANSI
AND m.Year = 2023
WHERE m.State_ANSI IS NULL;

-- Result:
-- 26 states

-- Insight:
-- These states reported no milk production data
-- for 2023, which could indicate either missing
-- reporting or limited dairy production.



-- ==================================================
-- Question 9
-- List all states with cheese production values
-- including states that did not produce cheese
-- in April 2023.
-- ==================================================

SELECT s.State, c.Value
FROM state_lookup s
LEFT JOIN cheese_production c
ON s.State_ANSI = c.State_ANSI
AND c.Year = 2023
AND c.Period = 'APR';

-- Key Result:
-- Delaware did not produce cheese in April 2023.

-- Insight:
-- Helps identify regions with zero production
-- that might represent market expansion opportunities.



-- ==================================================
-- Question 10
-- Average coffee production for years where
-- honey production exceeded 1 million
-- ==================================================

SELECT AVG(c.Value) AS avg_coffee_production
FROM coffee_production c
WHERE c.Year IN (
SELECT h.Year
FROM honey_production h
WHERE h.Value > 1000000
);

-- Result:
-- 6426666.666666667

-- Insight:
-- This query compares production levels across commodities,
-- helping analysts identify relationships between agricultural outputs.