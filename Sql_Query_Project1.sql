CREATE DATABASES sql_poroject_1;

CREATE TABLE retail_sales 
	(
		transactios_id INT PRIMARY KEY,
		sale_date DATE,
		sale_time TIME,
		customer_id INT,
		gender VARCHAR(15),
		age INT,
		category VARCHAR(15),
		quantity INT,
		price_per_unit FLOAT,
		cogs FLOAT,
		total_sale FLOAT
	)

SELECT * FROM retail_sales LIMIT 20;
SELECT COUNT(*) FROM retail_sales;


-- CLEAN
SELECT * FROM retail_sales
	WHERE 
		transactios_id IS NULL OR
		sale_date IS NULL OR
		sale_time IS NULL OR
		customer_id IS NULL OR
		gender IS NULL OR
		age IS NULL OR
		category IS NULL OR
		quantity IS NULL OR
		price_per_unit IS NULL OR
		cogs IS NULL OR
		total_sale IS NULL;

DELETE FROM retail_sales
	WHERE 
		transactios_id IS NULL OR
		sale_date IS NULL OR
		sale_time IS NULL OR
		customer_id IS NULL OR
		gender IS NULL OR
		-- age IS NULL OR
		category IS NULL OR
		quantity IS NULL OR
		price_per_unit IS NULL OR
		cogs IS NULL OR
		total_sale IS NULL;

SELECT CAST(AVG(age) AS INT) AS RATA_RATA_AGE FROM retail_sales;
UPDATE retail_sales
	SET age = 41
	WHERE age IS NULL;

-- EXPLORATION DATA
SELECT COUNT(*) FROM retail_sales;
-- ada berapa customer, total?
SELECT COUNT(age) FROM retail_sales;
-- unik customer kita
SELECT COUNT(DISTINCT customer_id) AS total_customer;

-- data analyst key problem & answers

-- Question 1 : write a SQL QUERY to retrevieve all column for sale made on '2022-11-5'
SELECT * FROM retail_sales WHERE sale_date = '2022-11-5';

-- Question 2 :write a SQL QUERY to retrevieve all transanctions_id where the category is 'Clothing' and the quantity sold more than 4 in the month of nov-2022
SELECT * FROM retail_sales 
	WHERE category = 'Clothing' AND quantity >= 4 AND TO_CHAR(sale_date, 'YYYY-MM') = '2022-11';

-- Question 3 : write a SQL QUERY to calculate the total_sale for each category
SELECT category, SUM(total_sale) AS total_buy, COUNT(*) AS order_buy FROM retail_sales GROUP BY category;

-- Question 4 : write a SQL QUERY to find the average age of customers who purchased items from the 'Beauty' category
SELECT category, CAST(AVG(age) AS INT) AS average_age FROM retail_sales GROUP BY category HAVING category = 'Beauty';

-- Question 5 : write a SQL QUERY to find all transactions where total_sale is greater than 1000
SELECT * FROM retail_sales WHERE total_sale > 1000;

-- Question 6 : write a SQL QUERY to find the total number of transactions made by each gender in each category
SELECT category, gender, COUNT(transactios_id) AS total_transaksi FROM retail_sales GROUP BY category, gender ORDER BY category ASC;

-- Question 7 : write a SQL QUERY to calculate the average sale for each month, find out best selling month in each year
SELECT 
	year, month, avg_total
FROM (
	SELECT 
		EXTRACT(YEAR FROM sale_date) AS year,
		EXTRACT(MONTH FROM sale_date) AS month,
		CAST(AVG(total_sale) AS DECIMAL(10,2)) AS avg_total,
		RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC)
		FROM retail_sales GROUP BY year, month
		-- ORDER BY year,avg_total DESC;
) as table1 WHERE rank = 1;
	
-- Question 8 : write a SQL QUERY to find 5 customers based o the highest total_sale
SELECT customer_id, SUM(total_sale) as total_penjualan FROM retail_sales GROUP BY customer_id ORDER BY total_penjualan DESC LIMIT 5;

-- Question 9 : write a SQL QUERY to find the number of unique customers who purchesed items from each category
SELECT category,COUNT(DISTINCT customer_id) FROM retail_saleS GROUP BY category;

-- Question 10 : write a SQL QUERY to create each shift and number of orders 
WITH hourly_sale
AS (
	SELECT *,
		CASE
			WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
			WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
			ELSE 'Evening'
		END as shift
	FROM retail_sales
) SELECT shift, COUNT(*) as total_orders FROM hourly_sale GROUP BY shift;

--  End Of Projects