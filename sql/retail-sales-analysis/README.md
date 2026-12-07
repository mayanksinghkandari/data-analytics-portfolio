# Retail Sales Analysis with PostgreSQL

## Business problem

A retail manager needs to understand where the business generates revenue and profit, which parts of the assortment lose money, and how sales change over time. This project uses order-line data to identify where the manager should investigate pricing, promotions, and product performance.

## Dataset and tools

- **Dataset** — Sample Superstore CSV from Kaggle. Each row represents one item line in an order. The 21 fields cover orders, shipping, customers, geography, products, sales, quantity, discounts, and profit. [Kaggle dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)
- **Tools** — PostgreSQL for analysis, pgAdmin for CSV import and SQL execution, and GitHub for the portfolio.
- **Metric definitions** — Sales and profit are summed from the CSV fields. Orders are counted by distinct order ID. Profit margin is total profit divided by total sales. Trends use order dates.

## Run the project

1. Create or open a PostgreSQL database in pgAdmin. Run the setup statement and follow the import instructions in [01_create_table.sql](01_create_table.sql).
2. Run the import check after loading the CSV.
3. Open [02_basic_analysis.sql](02_basic_analysis.sql), then [03_advanced_analysis.sql](03_advanced_analysis.sql). In the Query Tool, highlight and run one statement at a time to see its result grid.
4. Fill in **Key Insights** using your own query results. Each SQL statement includes a Hinglish walkthrough and the expected column names.

## Questions answered

| Query | Business question |
| --- | --- |
| B1 | What are total sales, total profit, and total orders? |
| B2 | What are sales and profit by region? |
| B3 | What are sales and profit by category? |
| B4 | Which sub-categories have negative total profit? |
| B5 | Who are the 10 customers with the most sales? |
| A1 | How do sales change by calendar month? |
| A2 | Which products rank in the top three by sales within each category, including ties? |
| A3 | How do profit and profit margin vary across discount bands? |
| A4 | How do annual sales compare with the previous calendar year? |

## Key Insights

- Overall performance — [insight from query B1]
- Regional performance — [insight from query B2]
- Category performance — [insight from query B3]
- Loss-making sub-categories — [insight from query B4]
- Top customers — [insight from query B5]
- Monthly sales trend — [insight from query A1]
- Top products by category — [insight from query A2]
- Discount bands and profit — [insight from query A3]
- Year-over-year growth — [insight from query A4]

## Recommendations for a manager

- If a region or category generates high sales with low profit, review its product mix and investigate the sub-categories driving losses before expanding it (B2–B4).
- Review inventory availability for the highest-selling products and use the sales trend to plan for months with stronger demand. Check product profitability before increasing stock (A1–A2).
- Where a discount band has weak margins, compare similar products and regions before changing promotion policy. Consider testing a revised discount with a small pilot (A3).
- Check that both calendar years have comparable date coverage before using annual growth to set targets (A4).

## Folder structure

```text
sql/retail-sales-analysis/
├── 01_create_table.sql
├── 02_basic_analysis.sql
├── 03_advanced_analysis.sql
└── README.md
```

## Practice questions

1. Which customer segment has the highest average sales per order? Count each order once.
2. Which five states have the highest profit margin among states with at least 50 distinct orders?
3. What is the average number of days from order to shipment for each ship mode? Give each order equal weight.
4. What percentage of each region's total sales comes from each category?
5. What is the running total of monthly sales within each calendar year?
