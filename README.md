# Online Bookstore SQL Analysis | PostgreSQL

An SQL portfolio project for exploring bookstore sales, customer purchasing patterns, product performance and inventory using a relational PostgreSQL database.

## Project Objectives

- Design and populate a relational database using CSV files.
- Analyze revenue, customer orders, book prices and stock.
- Identify best-selling genres and authors and top-spending customers.
- Estimate inventory remaining after fulfilling orders.

## Database Schema

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    BOOKS ||--o{ ORDERS : contains
    CUSTOMERS {
        int customer_id PK
        varchar name
        varchar city
        varchar country
    }
    BOOKS {
        int book_id PK
        varchar title
        varchar author
        varchar genre
        numeric price
        int stock
    }
    ORDERS {
        int order_id PK
        int customer_id FK
        int book_id FK
        date order_date
        int quantity
        numeric total_amount
    }
```

The full schema also includes customer contact fields and book publication year.

## Tools and SQL Concepts

- PostgreSQL and pgAdmin / psql
- Primary and foreign keys, relational database modeling
- SELECT, WHERE, DISTINCT, ORDER BY, LIMIT
- INNER JOIN, LEFT JOIN, GROUP BY, HAVING
- SUM, AVG, COUNT, COALESCE and common table expressions (CTEs)

## Business Questions

### Basic analysis (11)
1. List fiction books.
2. Find books published after 1950.
3. Identify customers in Canada.
4. Retrieve November 2023 orders.
5. Calculate total stock.
6. Find the most expensive book.
7. Identify customers with multi-unit orders.
8. Retrieve orders above 20.
9. List available genres.
10. Find the lowest-stock book.
11. Calculate total revenue.

### Advanced analysis (9)
1. Calculate quantity sold by genre.
2. Calculate average Fantasy book price.
3. Find customers with at least two orders.
4. Identify the most frequently ordered book.
5. Find the three most expensive Fantasy books.
6. Calculate quantity sold by author.
7. Identify cities with customers whose cumulative spend exceeds 30.
8. Find the highest-spending customer.
9. Estimate the remaining stock.

## Repository Contents

| File | Description |
|---|---|
| [01_database_schema.sql](01_database_schema.sql) | Three related tables and constraints |
| [02_import_data.sql](02_import_data.sql) | Client-side CSV imports for psql and sequence synchronization |
| [03_sales_analysis.sql](03_sales_analysis.sql) | 20 documented analytical queries |
| [data/](data/) | Three CSV datasets and column specifications |
| [Online_Bookstore_SQL_Presentation.pptx](Online_Bookstore_SQL_Presentation.pptx) | Project presentation with business insights |

## How to Run

Create a **new, empty** PostgreSQL database called `bookstore_analysis`. The included datasets (Books.csv, Customers.csv and Orders.csv) are already in the data folder. The customer file contains pseudonyms and blank contact fields for public sharing. Ensure dates use an unambiguous format, preferably YYYY-MM-DD.

From the project root, using psql:

```bash
psql -d bookstore_analysis -v ON_ERROR_STOP=1 -f 01_database_schema.sql
psql -d bookstore_analysis -v ON_ERROR_STOP=1 -f 02_import_data.sql
psql -d bookstore_analysis -v ON_ERROR_STOP=1 -f 03_sales_analysis.sql
```

Add the appropriate connection options for your local PostgreSQL installation. In pgAdmin, run the schema in Query Tool, import the CSVs manually (books, customers, then orders), and execute the analysis script. The import script uses psql-specific commands; it is not directly executable in pgAdmin Query Tool. If later inserting rows without explicit IDs, synchronize the SERIAL sequences using the SELECT setval statements in the import file.

## Results and Business Insights

Order records cover 9 December 2022 through 7 December 2024. Amounts use the currency units in the dataset (currency code unspecified).

| Metric | Result |
|---|---:|
| Books | 500 |
| Registered customers | 500 |
| Orders | 500 |
| Unique ordering customers | 307 |
| Customers with 2+ orders | 139 |
| Units sold | 2,697 |
| Total revenue | 75,628.66 |
| Average order value | 151.26 |
| Starting stock (as supplied) | 25,056 |
| Estimated remaining stock | 22,359 |

- Romance led revenue (13,086.98); Mystery led units sold (504).
- 139 of 307 ordering customers (45.3%) placed at least two orders.
- The inventory calculation returns negative remaining stock for 30 titles, suggesting a need to check the definition of starting stock, restocking or data quality. Do not interpret these as confirmed stockouts.
- All 500 order rows match an existing customer and book, and order totals agree with unit price multiplied by quantity.

## Notes

- Books and Orders CSVs are unchanged. The public-sharing customer copy preserves IDs, city and country, replaces names with pseudonyms and blanks email and phone. Verify permission to share all datasets.
- The SQL was reorganized from the original 20-question project; syntax issues and query/question mismatches were corrected.
- Remaining stock assumes the stock column describes starting inventory before the recorded orders.
- All 20 analysis queries were executed against the supplied data in local SQLite with PostgreSQL DATE literals adapted. PostgreSQL schema/import scripts were reviewed but not run on a live PostgreSQL server.

## Author

**Atharv Kumar Verma**  
B.Tech Computer Science and Engineering  
Data Analyst Portfolio
