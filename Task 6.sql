-- Task 6:Subqueries and Nested Queries 
-- Objective: Use subqueries in SELECT, WHERE, and FROM 
-- Tools :DB Browser for SQLite / MySQL Workbench 
-- Deliverables:SQL queries with nested logic
USE ecommerce;
SELECT * FROM 31_startups;
-- Show each row’s profit and the average profit across all startups
SELECT 
    `RND`,
    `Administration`,
    `Marketing Spend`,
    `State`,
    `Profit`,
    (SELECT AVG(`Profit`) FROM `31_startups`) AS avg_profit
FROM `31_startups`;

-- Find startups whose profit is above the average profit of their state
SELECT *
FROM `31_startups` s
WHERE `Profit` > (
    SELECT AVG(`Profit`)
    FROM `31_startups`
    WHERE `State` = s.`State`
);

-- List startups located in states where the average profit exceeds ₹1,00,000
SELECT *
FROM `31_startups`
WHERE `State` IN (
    SELECT `State`
    FROM `31_startups`
    GROUP BY `State`
    HAVING AVG(`Profit`) > 150000
);

-- Find states that have at least one startup with profit over ₹1,50,000
SELECT DISTINCT `State`
FROM `31_startups` s
WHERE EXISTS (
    SELECT 1
    FROM `31_startups`
    WHERE `State` = s.`State` AND `Profit` > 150000
);

-- Find the row with the highest profit
SELECT *
FROM `31_startups`
WHERE `Profit` = (
    SELECT MAX(`Profit`)
    FROM `31_startups`
);