-- A1 | How do total sales change month by month?
SELECT DATE_TRUNC('month', order_date::timestamp)::date AS month_start,
       SUM(sales) AS total_sales
FROM public.retail_sales
GROUP BY month_start
ORDER BY month_start;

-- DATE_TRUNC har order date ko us month ke pehle din par laata hai.
-- GROUP BY se har month-year ki sales judti hain aur trend date order mein dikhta hai.
-- Output columns: month_start | total_sales
-- Common mistake: Grouping by month number alone combines the same month across years.
-- Import order_date as DATE with the right source locale before running this query.
-- Months with no order lines are absent from the output.

-- A2 | Which products rank in the top 3 for sales in each category?
WITH product_sales AS (
    SELECT category,
           product_id,
           MIN(product_name) AS product_name,
           SUM(sales) AS total_sales
    FROM public.retail_sales
    GROUP BY category, product_id
),
ranked_products AS (
    SELECT category,
           product_id,
           product_name,
           total_sales,
           RANK() OVER (
               PARTITION BY category
               ORDER BY total_sales DESC
           ) AS sales_rank
    FROM product_sales
)
SELECT category, product_id, product_name, total_sales, sales_rank
FROM ranked_products
WHERE sales_rank <= 3
ORDER BY category, sales_rank, product_id;

-- Pehle har category aur product ID ki total sales nikalti hain. MIN ek display name choose karta hai.
-- PARTITION BY se ranking har category mein phir se shuru hoti hai. Equal sales par same rank milta hai.
-- Output columns: category | product_id | product_name | total_sales | sales_rank
-- Common mistake: A window result cannot be filtered in WHERE at the same query level.
-- Filter it in the outer SELECT. Keep only sales in the window ORDER BY to preserve ties.
-- RANK can skip positions after ties and may return more than three products per category.

-- A3 | How does observed profitability vary across discount bands?
WITH discount_bands AS (
    SELECT CASE
               WHEN discount IS NULL THEN 5
               WHEN discount = 0 THEN 1
               WHEN discount <= 0.20 THEN 2
               WHEN discount <= 0.40 THEN 3
               ELSE 4
           END AS band_order,
           sales,
           profit
    FROM public.retail_sales
)
SELECT CASE band_order
           WHEN 1 THEN '0%'
           WHEN 2 THEN '>0% to 20%'
           WHEN 3 THEN '>20% to 40%'
           WHEN 4 THEN '>40%'
           ELSE 'Unknown'
       END AS discount_band,
       COUNT(*) AS line_items,
       SUM(sales) AS total_sales,
       SUM(profit) AS total_profit,
       ROUND(100 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct
FROM discount_bands
GROUP BY band_order
ORDER BY band_order;

-- CASE WHEN discount ko band mein rakhta hai. Har band ki line count, sales aur profit dikhti hai.
-- Profit margin ke liye total profit ko total sales se divide karke 100 se multiply karte hain.
-- Output columns: discount_band | line_items | total_sales | total_profit | profit_margin_pct
-- Common mistake: A 20% discount is stored as 0.20. Put narrower CASE conditions first.
-- Use NULLIF for zero sales. Product mix can influence the observed margins in each band.

-- A4 | How much did total sales grow compared with the previous calendar year?
WITH annual_sales AS (
    SELECT EXTRACT(YEAR FROM order_date)::integer AS sales_year,
           SUM(sales) AS total_sales
    FROM public.retail_sales
    GROUP BY sales_year
),
year_comparison AS (
    SELECT sales_year,
           total_sales,
           LAG(sales_year) OVER (ORDER BY sales_year) AS prior_year,
           LAG(total_sales) OVER (ORDER BY sales_year) AS prior_sales
    FROM annual_sales
)
SELECT sales_year,
       total_sales,
       CASE WHEN prior_year = sales_year - 1 THEN prior_sales END AS previous_year_sales,
       CASE WHEN prior_year = sales_year - 1 THEN
           ROUND(100 * (total_sales - prior_sales) / NULLIF(prior_sales, 0), 2)
       END AS yoy_growth_pct
FROM year_comparison
ORDER BY sales_year;

-- Pehle har saal ki total sales nikalti hain. LAG pichhli row ka year aur sales laata hai.
-- Agar woh turant pichhla calendar year hai, sales ka difference previous sales se divide karke growth percent milta hai.
-- Output columns: sales_year | total_sales | previous_year_sales | yoy_growth_pct
-- Common mistake: LAG on raw order rows compares transactions. Aggregate by year first.
-- LAG can jump across a missing year. The year check leaves the comparison NULL in that case
-- and for the first year. A zero previous-year total also leaves growth NULL.
-- Verify calendar-year coverage before interpreting the growth rate.
