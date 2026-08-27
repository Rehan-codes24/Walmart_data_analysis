use walmart_analysis;

-- TOTAL COUNT --
SELECT COUNT(*) FROM walmart_info;

-- INFORMATION ABOUT DATA -- 
SELECT * from walmart_info;


-- Q1: What are the different payment methods, and how many transactions and items were sold with each method?
SELECT 
    payment_method,
    COUNT(*) AS no_payments,
    SUM(quantity) AS no_qty_sold
FROM
    walmart_info
GROUP BY payment_method
ORDER BY no_qty_sold DESC;


 -- Q2: Which category branch wise received the highest average rating in each branch?
SELECT 
	branch, category, avg_rating 
from (
    SELECT
		branch,
		category,
		AVG(rating) as avg_rating,
		RANK() OVER(partition by branch ORDER BY AVG(rating) DESC) AS rnk 
	FROM walmart_info
	group by branch, category
) as ranked 
WHERE rnk = 1;


-- Q3: What is the busiest day of the week for each branch based on transaction volume?
SELECT 
	branch, day_name, total_vol
from (
	SELECT 
		branch,
		DAYNAME(date) AS day_name,
		sum(quantity) as total_vol,
		RANK() OVER(partition by branch order by SUM(quantity) desc) as rnk 
	FROM walmart_info
group by branch, day_name)
as ranked 
where rnk = 1 ;


-- Q4: How many items were sold through each payment method?
select 
	payment_method,
    sum(quantity)  as no_qty_sold
from walmart_info
group by payment_method
order by no_qty_sold desc;


-- Q5: What are the average, minimum, and maximum ratings for each category in each city?
SELECT 
	category,
    city,
	avg(rating) as avg_rating,
	max(rating) as max_rating,
    min(rating)as min_rating
FROM walmart_info
group by city, category ;


-- Q6 : What is the total profit for each category, ranked from highest to lowest?
SELECT
	distinct(category),
    sum(unit_price * quantity * profit_margin) as total_profit
FROM walmart_info
group by category
order by total_profit desc;
    
    
-- Q7: What is the most frequently used payment method in each branch?
SELECT branch, payment_method, total_trans
FROM (
    SELECT 
        branch, 
        payment_method, 
        COUNT(*) as total_trans,
        RANK() OVER (PARTITION BY branch ORDER BY COUNT(*) DESC) as rnk
    FROM walmart_info
    GROUP BY branch, payment_method
) AS ranked
WHERE rnk = 1;


-- Q8: How many transactions occur in each shift (Morning, Afternoon, Evening) across branches?
SELECT
	branch,
    CASE 
        WHEN HOUR(TIME(time)) < 12 THEN 'Morning'
        WHEN HOUR(TIME(time)) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
	COUNT(*) AS num_invoices
FROM walmart_info
GROUP BY branch, shift
ORDER BY branch, num_invoices DESC;


-- Q9: Which branches experienced the largest decrease in revenue compared to the previous year?
WITH revenue_2019 AS (
    SELECT 
        branch,
        SUM(total) AS revenue
    FROM walmart_info
    WHERE YEAR(date) = 2019
    GROUP BY branch
),
revenue_2020 AS (
    SELECT 
        branch,
        SUM(total) AS revenue
    FROM walmart_info
    WHERE YEAR(date) = 2020
    GROUP BY branch
)
SELECT 
    r2019.branch,
    r2019.revenue AS last_year_revenue,
    r2020.revenue AS current_year_revenue,
    ROUND(((r2019.revenue - r2020.revenue) / r2019.revenue) * 100, 2) AS revenue_decrease_ratio
FROM revenue_2019 AS r2019
JOIN revenue_2020 AS r2020 ON r2019.branch = r2020.branch
WHERE r2019.revenue > r2020.revenue
ORDER BY revenue_decrease_ratio DESC ;


