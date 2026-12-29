# SQL Data Warehouse

A data warehouse built in **SQL Server** with T-SQL, using a **Medallion architecture** (Bronze, Silver, Gold). It combines customer, product and sales data from two source systems, a CRM and an ERP, into a star schema ready for reporting.

![Data flow](docs/data_flow.svg)

## Architecture

| Layer | Purpose | Objects | Load method |
|---|---|---|---|
| **Bronze** | Raw data, as delivered | 6 tables | `BULK INSERT`, truncate and insert |
| **Silver** | Cleaned and standardised | 6 tables | Stored procedure, truncate and insert |
| **Gold** | Business-ready star schema | 3 views | Calculated when queried |

## What the silver layer fixes

- **Duplicate customers:** keeps the newest record per customer and drops rows with no id.
- **Unwanted spaces:** trims customer names.
- **Coded values:** turns codes for gender, marital status, product line and country into readable values, with `n/a` for unknowns.
- **Product keys:** splits the source key into a category id and a product key.
- **Product history:** derives each version's end date from the next version's start date.
- **Dates:** converts integer dates to `DATE`; invalid values and future birth dates become `NULL`.
- **Sales and price:** recalculates missing or inconsistent sales from quantity and price, derives a missing or zero price from sales, and treats a negative price as a sign error.
- **Join keys:** removes prefixes and dashes so ERP ids match CRM ids.

## Data model

### Source integration

![Integration model](docs/integration_model.svg)

### Star schema

![Star schema](docs/star_schema.svg)

- `gold.dim_customers`: one row per customer, enriched with birth date, gender and country from the ERP.
- `gold.dim_products`: current products only, with category details.
- `gold.fact_sales`: one row per sales order line, linked to both dimensions by surrogate keys.

The editable diagrams are the `.drawio` files in [`docs/`](docs/).

## Repository structure

```text
datasets/    placeholder for the source CSV files (not included)
docs/        diagrams (.drawio and .svg)
scripts/
  init_database.sql
  bronze/    ddl_bronze.sql, proc_load_bronze.sql
  silver/    ddl_silver.sql, proc_load_silver.sql
  gold/      ddl_gold.sql
tests/       quality_checks_silver.sql, quality_checks_gold.sql
```

## How to run it

**You need:** SQL Server, SQL Server Management Studio (or VS Code with the MSSQL extension), and the six source CSV files.

> **Warning:** `scripts/init_database.sql` **drops and recreates** the `DataWarehouse` database. Do not run it against a database you want to keep.

1. Run `scripts/init_database.sql` to create the database and the three schemas.
2. In `scripts/bronze/proc_load_bronze.sql`, change the CSV file paths to match your machine.
3. Run `scripts/bronze/ddl_bronze.sql`, then `proc_load_bronze.sql`.
4. Run `scripts/silver/ddl_silver.sql`, then `proc_load_silver.sql`.
5. Load the data:

   ```sql
   EXEC bronze.load_bronze;
   EXEC silver.load_silver;
   ```

6. Run `scripts/gold/ddl_gold.sql` to create the views.
7. Run the scripts in `tests/`. Queries marked "no results" should return nothing; the `DISTINCT` queries are for reviewing values. The silver birth date check can still list very old dates, which are kept on purpose.

## Credits

Built while following the SQL course by [Data with Baraa](https://github.com/DataWithBaraa/sql-data-warehouse-project), whose project design and datasets this is based on.
