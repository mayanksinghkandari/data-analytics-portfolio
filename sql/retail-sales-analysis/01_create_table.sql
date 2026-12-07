-- Setup | Where will we store the order lines used to measure retail performance?
CREATE TABLE public.retail_sales (
    row_id integer PRIMARY KEY,
    order_id text NOT NULL,
    order_date date NOT NULL,
    ship_date date,
    ship_mode text,
    customer_id text NOT NULL,
    customer_name text,
    segment text,
    country text,
    city text,
    state text,
    postal_code text,
    region text,
    product_id text NOT NULL,
    category text,
    sub_category text,
    product_name text,
    sales numeric NOT NULL,
    quantity integer NOT NULL,
    discount numeric CHECK (discount BETWEEN 0 AND 1),
    profit numeric NOT NULL
);

-- Har CSV row ek order line hai. row_id unique hai, aur order_id repeat ho sakta hai.
-- DATE se date analysis easy hota hai. NUMERIC decimal values preserve karta hai aur TEXT postal code ke leading zeros rakhta hai.
-- Output: CREATE TABLE status. Is statement ka result grid nahi hota.

-- Import in pgAdmin
-- 1. Download and unzip the Kaggle Sample Superstore dataset. Use the CSV with
--    all 21 columns in the order shown above. Open the Query Tool for your
--    PostgreSQL database and run the CREATE TABLE statement once.
-- 2. In the browser tree, refresh Schemas > public > Tables. Right-click
--    retail_sales, choose Import/Export Data, and switch to Import.
-- 3. Select the CSV. Choose CSV format, turn Header on, and use comma as the
--    delimiter and double quote as quote and escape. Keep all columns selected
--    in table order. Header skips the first row. Values are mapped by position.
-- 4. Choose the CSV's encoding. Use UTF8 for a UTF-8 file. If you get an
--    invalid byte sequence error, confirm the source encoding and either
--    select it (e.g. WIN1252 for a Windows-1252 file) or save a UTF-8 copy.
-- 5. Click OK and check the import result. Once it succeeds, run the check below.
--    If you see a duplicate row_id error, check whether you already imported
--    the file successfully before retrying.

-- If the date import fails or the CSV uses ambiguous dates
-- * Inspect the raw Order Date and Ship Date fields in a text editor. Use an
--   unambiguous date to identify the source order, such as 11/25/2017 for
--   month/day/year or 25/11/2017 for day/month/year.
-- * In Excel or Power Query, import the CSV and explicitly interpret both
--   date columns using the source locale (e.g. English (United States) for
--   month/day/year or English (United Kingdom) for day/month/year). Treat
--   postal codes as text when opening the file to preserve leading zeros.
-- * Export a new CSV with both dates formatted as YYYY-MM-DD. Verify the actual
--   CSV text in a text editor, then retry pgAdmin import using the new file.
--   If a date is invalid even with the right locale, check the source row
--   and correct it using the original data before exporting again.
-- * A SET DateStyle in the Query Tool applies to that session. The import
--   dialog can use a separate session, so ISO dates are a reliable fix there.

-- Import check | Is the dataset ready to use, and what order dates does it cover?
SELECT COUNT(*) AS imported_rows,
       MIN(order_date) AS first_order_date,
       MAX(order_date) AS last_order_date
FROM public.retail_sales;

-- COUNT(*) batata hai kitni order lines import hui hain.
-- MIN aur MAX se date range check karo. Isse source file ki dates ke saath compare kar sakte ho.
-- Output columns: imported_rows | first_order_date | last_order_date
