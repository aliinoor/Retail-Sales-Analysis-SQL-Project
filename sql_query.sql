-- SQL Retail Sales Analysis - P1
create database sql_project_p1;
USE sql_project_p1;

CREATE TABLE retail_sales(
	transactions_id INT PRIMARY KEY,
    sale_date DATE,
	sale_time TIME,
	customer_id	INT,
    gender VARCHAR(10),
	age	INT,
    category VARCHAR(15),
	quantiy INT,
	price_per_unit FLOAT,
	cogs FLOAT,
	total_sale FLOAT
    );
    
-- DATA CLEANING:

SELECT * FROM retail_sales
WHERE 
    transactions_id IS NULL OR sale_date IS NULL OR sale_time IS NULL OR 
    customer_id IS NULL OR gender IS NULL OR category IS NULL OR 
    quantiy IS NULL OR price_per_unit IS NULL OR cogs IS NULL OR total_sale IS NULL;

DELETE FROM retail_sales
WHERE
	transactions_id IS NULL OR sale_date IS NULL OR sale_time IS NULL OR 
    customer_id IS NULL OR gender IS NULL OR category IS NULL OR 
    quantiy IS NULL OR price_per_unit IS NULL OR cogs IS NULL OR total_sale IS NULL;
	
SET SQL_SAFE_UPDATES=0;

-- DATA EXPLORATION:
-- How many sales we have?
SELECT COUNT(*) as total_sales FROM retail_sales;

-- How many unique customers?
SELECT COUNT(DISTINCT customer_id) as total_customers FROM retail_sales;

-- How many categorys?
SELECT DISTINCT category as total_caterogy FROM retail_sales;

-- Data Analysis & Business Problems:
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05?
SELECT *
FROM retail_sales
WHERE sale_date = "2022-11-05";

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
SELECT *
FROM retail_sales
WHERE 
    category = 'Clothing'
    AND 
    quantiy >= 4
    AND
    DATE_FORMAT(sale_date, '%Y-%m') = '2022-11';

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
SELECT
	category,
	SUM(total_sale) as net_sale,
    COUNT(*) as total_orders
FROM retail_sales
GROUP BY category;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
SELECT
	ROUND(AVG(age),2) as avg_age
FROM retail_sales
WHERE category = "Beauty";

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
SELECT * FROM retail_sales
WHERE total_sale > 1000;

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
SELECT
	category,
    gender,
    COUNT(*) as total_transactions
FROM retail_sales
GROUP BY
	category,
    gender
ORDER BY 1;

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
SELECT
	YEAR(sale_date) as year,
    MONTH(sale_date) as month,
    ROUND(AVG(total_sale),2) as avg_monthly_sale
FROM retail_sales
GROUP BY 1,2
ORDER BY 1,2;
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
SELECT
	customer_id,
    SUM(total_sale) as total_sales
FROM retail_sales
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT 
	category,
    COUNT(DISTINCT customer_id) as unique_cstomers
FROM retail_sales
group by category;

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

SELECT
	CASE
		WHEN HOUR (sale_time) < 12 THEN "Morining"
        WHEN HOUR (sale_time) BETWEEN 12 AND 17 THEN "Afternoon"
        ELSE "Evening"
	END AS shift,
	COUNT(*) AS total_orders
    
FROM retail_sales
GROUP BY shift;

 -- END OF PROJECT






