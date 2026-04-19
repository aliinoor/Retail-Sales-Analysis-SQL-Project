# Retail-Sales-Analysis-SQL-Project
A comprehensive SQL project analyzing retail sales data to uncover consumer trends and business insights.
Project Overview

**Project Title:** Retail Sales Analysis

Database: p1_retail_db

This project is designed to demonstrate SQL skills and data analysis techniques typically used by data analysts to explore, clean, and analyze retail sales data. The project involves setting up a retail sales database, performing exploratory data analysis (EDA), and answering specific business questions through SQL queries.

**Objectives**
Data Cleaning: Identify and remove any records with null values.
Exploratory Data Analysis (EDA): Perform basic exploratory data analysis to understand the dataset.
Business Analysis: Use SQL to answer specific business questions and derive insights from the sales data.


**Project Structure**

**1. Database Setup**
Table Creation: The project starts by creating a table named retail_sales to store the sales data.

```sql
Retail Sales Analysis - P1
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
```


**2. Data Exploration & Cleaning**

* Record Count: Determine the total number of records in the dataset.
* Customer Count: Find out how many unique customers are in the dataset.
* Category Count: Identify all unique product categories in the dataset.
* Null Value Check: Check for any null values in the dataset and delete records with missing data.

```sql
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
```
**3. Data Analysis & Findings**
The following SQL queries were developed to answer specific business questions:

```sql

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
```
## Findings & Insights

### 1. Customer Demographics
* **Gender Distribution:** The data shows a balanced distribution of transactions between Male and Female customers across most categories.
* **Age Insights:** The average age of customers in the 'Beauty' category is approximately 40 years, suggesting a mature target audience for skincare and cosmetic marketing.
* **High-Value Customers:** A small segment of "Top 5" customers contributes significantly to total revenue, indicating the importance of loyalty programs.

### 2. Category Performance
* **Top Performers:** 'Electronics' and 'Clothing' are the primary revenue drivers, showing the highest total sales and transaction counts.
* **Beauty Category:** While it may have lower total volume compared to Electronics, it maintains a steady average sale price, making it a stable niche.

### 3. Sales Trends
* **Peak Season:** Based on monthly analysis, certain months (like November) show significant spikes in sales, likely driven by seasonal promotions or holidays.
* **Hourly Peaks:** The 'Evening' shift is the busiest time for the store, with a high concentration of orders occurring after 5:00 PM. This suggests that customers prefer shopping after work or during leisure hours.

## Business Recommendations

1.  **Inventory Management:** Since 'Electronics' and 'Clothing' are top sellers, the store should ensure high stock levels for these categories, especially during the peak months identified in the trend analysis.
2.  **Targeted Marketing:** Marketing campaigns for the 'Beauty' category should be tailored toward the 35-45 age demographic, focusing on platforms they frequent most.
3.  **Operational Optimization:** Staffing should be increased during the 'Evening' shift to handle the higher volume of transactions and improve customer service.
4.  **Customer Retention:** Implement a reward system for the top 5 highest-spending customers to encourage repeat business and increase their lifetime value (LTV).

## Conclusion

This project successfully transitioned from raw data to actionable insights. By cleaning the dataset and applying structured SQL queries, I identified key sales drivers, peak shopping times, and customer preferences. These findings provide a solid foundation for data-driven decision-making in a retail environment, demonstrating the power of SQL in extracting business value from transactional records.



