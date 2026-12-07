-- B1 | What are total sales, total profit, and total orders?
SELECT SUM(sales) AS total_sales,
       SUM(profit) AS total_profit,
       COUNT(DISTINCT order_id) AS total_orders
FROM public.retail_sales;

-- SUM sabhi order lines ki sales aur profit jodta hai.
-- Ek order mein kai items ho sakte hain, isliye DISTINCT har order ko ek baar count karta hai.
-- Output columns: total_sales | total_profit | total_orders

-- B2 | What are the sales and profit in each region?
SELECT region,
       SUM(sales) AS total_sales,
       SUM(profit) AS total_profit
FROM public.retail_sales
GROUP BY region
ORDER BY total_sales DESC, region;

-- GROUP BY har region ki order lines ek saath rakhta hai.
-- SUM se region-wise totals milte hain, aur sabse zyada sales wala region pehle aata hai.
-- Output columns: region | total_sales | total_profit

-- B3 | What are the sales and profit in each category?
SELECT category,
       SUM(sales) AS total_sales,
       SUM(profit) AS total_profit
FROM public.retail_sales
GROUP BY category
ORDER BY total_sales DESC, category;

-- GROUP BY category se har category ki ek row milti hai.
-- Us row mein category ki saari sales aur profit ka total dikhta hai.
-- Output columns: category | total_sales | total_profit

-- B4 | Which sub-categories are making a net loss?
SELECT category,
       sub_category,
       SUM(profit) AS total_profit
FROM public.retail_sales
GROUP BY category, sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit, category, sub_category;

-- Pehle har sub-category ka net profit nikalta hai, jisme profitable aur loss wali lines dono hain.
-- HAVING total banne ke baad negative totals rakhta hai. Sabse bada loss pehle dikhta hai.
-- Output columns: category | sub_category | total_profit

-- B5 | Who are the top 10 customers by total sales?
SELECT customer_id,
       MIN(customer_name) AS customer_name,
       SUM(sales) AS total_sales
FROM public.retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC, customer_id
LIMIT 10;

-- Customer ID se har customer ki sales judti hain. MIN ek display name choose karta hai.
-- Sales highest se lowest sort hoti hain. Tie mein ID order decide karti hai, aur LIMIT 10 rows rakhta hai.
-- Output columns: customer_id | customer_name | total_sales
