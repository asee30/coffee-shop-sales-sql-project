-- ============================================================
-- PROJECT: COFFEE SHOP SALES ANALYSIS
-- Database: coffee_shop_analysis
-- Table: coffee_sales
-- author: Aseem kamboj
-- Dataset: Coffee Shop Sales
-- Records imported: 149,116
-- Tool: MySQL / MySQL Workbench
--
-- Revenue = transaction_qty * unit_price
-- Repeated queries from the practice list have been consolidated.
-- Queries are organized from basic to advanced.
-- ============================================================

USE coffee_shop_analysis;

-- Confirm database and available tables
SELECT DATABASE();
SHOW TABLES;


-- ============================================================
-- SECTION 1: DATA EXPLORATION
-- ============================================================

-- Q1. Display all records
SELECT *
FROM coffee_sales;

-- Q2. Count total records
SELECT COUNT(*) AS total_records
FROM coffee_sales;

-- Q3. Display unique product categories
SELECT DISTINCT product_category
FROM coffee_sales;

-- Q4. Display unique product types with unit price above 4
SELECT DISTINCT product_type
FROM coffee_sales
WHERE unit_price > 4;


-- ============================================================
-- SECTION 2: DATA FILTERING AND SORTING
-- ============================================================

-- Q5. Display transactions where more than 2 items were purchased
SELECT *
FROM coffee_sales
WHERE transaction_qty > 2;

-- Q6. Display transactions from the Astoria store
SELECT *
FROM coffee_sales
WHERE store_location = 'Astoria';

-- Q7. Display the 10 highest-priced records where unit price is above 3
SELECT product_type, unit_price
FROM coffee_sales
WHERE unit_price > 3
ORDER BY unit_price DESC
LIMIT 10;


-- ============================================================
-- SECTION 3: AGGREGATE FUNCTIONS
-- ============================================================

-- Q8. Calculate total quantity sold
SELECT SUM(transaction_qty) AS total_quantity_sold
FROM coffee_sales;

-- Q9. Calculate average unit price
SELECT AVG(unit_price) AS average_unit_price
FROM coffee_sales;

-- Q10. Find the highest unit price
SELECT MAX(unit_price) AS max_price
FROM coffee_sales;

-- Q11. Find the lowest unit price
SELECT MIN(unit_price) AS min_price
FROM coffee_sales;

-- Q12. Calculate total sales revenue
SELECT SUM(transaction_qty * unit_price) AS total_sales
FROM coffee_sales;


-- ============================================================
-- SECTION 4: GROUP BY AND HAVING ANALYSIS
-- ============================================================

-- Q13. Calculate total revenue by product category
SELECT
    product_category,
    SUM(transaction_qty * unit_price) AS total_revenue
FROM coffee_sales
GROUP BY product_category;

-- Q14. Count transactions by store location
SELECT
    store_location,
    COUNT(*) AS total_transactions
FROM coffee_sales
GROUP BY store_location;

-- Q15. Calculate total quantity sold by product type
SELECT
    product_type,
    SUM(transaction_qty) AS total_quantities
FROM coffee_sales
GROUP BY product_type;

-- Q16. Calculate average unit price by product category
SELECT
    product_category,
    AVG(unit_price) AS average_price
FROM coffee_sales
GROUP BY product_category;

-- Q17. Find product types with total quantity sold greater than 100
SELECT
    product_type,
    SUM(transaction_qty) AS total_quantities
FROM coffee_sales
GROUP BY product_type
HAVING SUM(transaction_qty) > 100;


-- ============================================================
-- SECTION 5: BUSINESS SALES ANALYSIS
-- ============================================================

-- Q18. Calculate monthly revenue, separated by year
-- Grouping by year and month prevents different years from
-- being combined into the same month.
SELECT
    YEAR(transaction_date) AS sales_year,
    MONTH(transaction_date) AS sales_month,
    SUM(unit_price * transaction_qty) AS total_revenue
FROM coffee_sales
GROUP BY
    YEAR(transaction_date),
    MONTH(transaction_date)
ORDER BY
    sales_year,
    sales_month;

-- Q19. Find the store with the highest number of transactions
SELECT
    store_location,
    COUNT(*) AS total_transactions
FROM coffee_sales
GROUP BY store_location
ORDER BY total_transactions DESC
LIMIT 1;

-- Q20. Find the top 5 product types by revenue
SELECT
    product_type,
    SUM(unit_price * transaction_qty) AS total_revenue
FROM coffee_sales
GROUP BY product_type
ORDER BY total_revenue DESC
LIMIT 5;

-- Q21. Calculate each product category's percentage contribution
-- to total revenue.
SELECT
    product_category,
    SUM(unit_price * transaction_qty) AS revenue,
    ROUND(
        SUM(unit_price * transaction_qty) * 100.0 /
        (SELECT SUM(unit_price * transaction_qty)
         FROM coffee_sales),
        2
    ) AS revenue_percentage
FROM coffee_sales
GROUP BY product_category;


-- ============================================================
-- SECTION 6: ADVANCED SQL
-- ============================================================

-- Q22. Rank product categories by revenue using DENSE_RANK()
SELECT
    product_category,
    SUM(unit_price * transaction_qty) AS total_revenue,
    DENSE_RANK() OVER (
        ORDER BY SUM(unit_price * transaction_qty) DESC
    ) AS revenue_ranking
FROM coffee_sales
GROUP BY product_category;

-- Q23. Classify transactions by time of day using CASE
-- Morning: before 12:00
-- Afternoon: 12:00 to before 17:00
-- Evening: 17:00 onwards
SELECT
    transaction_time,
    CASE
        WHEN HOUR(transaction_time) < 12 THEN 'Morning'
        WHEN HOUR(transaction_time) < 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS time_status
FROM coffee_sales;


-- ============================================================
-- END OF PROJECT QUERIES
-- ============================================================
