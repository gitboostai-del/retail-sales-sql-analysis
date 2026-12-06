# Retail Sales SQL Analysis

A beginner-to-intermediate SQL portfolio project analyzing a retail sales dataset. This project demonstrates practical SQL skills through 15+ queries of increasing complexity, covering core concepts through advanced techniques.

## Project Overview

This project simulates a real-world retail analytics workflow. Using a SQLite-compatible database schema with sample data, we answer business questions a data analyst might face: Which products are top sellers? Which customers are most valuable? How do sales trend over time?

## Skills Demonstrated

- **SQL**: SELECT, WHERE, GROUP BY, ORDER BY, JOINs (INNER, LEFT), subqueries, aggregations, CTEs, window functions
- **Excel**: Pivot tables, charts, and dashboard summarizing key findings (see `sales_dashboard.xlsx` instructions below)

## Files

| File | Description |
|------|-------------|
| `README.md` | Project overview and instructions |
| `schema_and_data.sql` | Database schema + sample data inserts |
| `queries.sql` | 15 SQL queries with comments explaining each |
| `excel_dashboard_guide.md` | Step-by-step guide to build the Excel dashboard |

## How to Run

### Option 1: SQLite (Recommended)

1. Install [SQLite](https://www.sqlite.org/download.html) or use [DB Browser for SQLite](https://sqlitebrowser.org/) (free GUI)
2. Open DB Browser → New Database → name it `retail_sales.db`
3. Go to **Execute SQL** tab, open and run `schema_and_data.sql`
4. Then open and run queries from `queries.sql` one at a time

### Option 2: Online (No Installation)

1. Go to [https://sqliteonline.com/](https://sqliteonline.com/)
2. Paste and run `schema_and_data.sql` first
3. Then run individual queries from `queries.sql`

### Option 3: PostgreSQL / MySQL

The queries use standard SQL and are compatible with PostgreSQL and MySQL with minor adjustments (e.g., date functions). Replace `strftime('%Y-%m', order_date)` with `DATE_FORMAT(order_date, '%Y-%m')` for MySQL or `TO_CHAR(order_date, 'YYYY-MM')` for PostgreSQL.

## Excel Dashboard

After running the queries, export results to CSV and follow `excel_dashboard_guide.md` to build a simple dashboard with:
- Monthly revenue trend (line chart)
- Top 10 products by revenue (bar chart)
- Customer segment breakdown (pie chart)
- KPI summary cards (total revenue, orders, avg order value)

## Database Schema

```
customers      → customer_id, name, city, segment
products       → product_id, name, category, unit_price
orders         → order_id, customer_id, order_date, status
order_items    → item_id, order_id, product_id, quantity, unit_price
```

## Sample Business Questions Answered

1. What is total revenue by product category?
2. Who are the top 10 customers by lifetime value?
3. What is the month-over-month revenue trend?
4. Which products have never been ordered?
5. What is each customer's rank within their segment by spend?
6. What is the 3-month rolling average of revenue?
7. Which orders contain more than 3 line items?
8. What percentage of revenue does each category contribute?

## Author

Built as a portfolio project to demonstrate SQL data analysis skills.