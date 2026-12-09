# BikeStores Data Warehouse & Graph Database Comparison

A data storage solutions comparison project built on the BikeStores sample database:
a relational data warehouse with full ETL and BI reporting, compared against a graph
database (Neo4j) implementation of the same data.

Group project (MSc Data Analytics): **Mulubah D. Lamah, Oluwaseun Omole, Gohar Ali**.

## What it covers

- **`1-bikestores-sql-server-sample-database/`**: scripts to create, populate, and tear
  down the source BikeStores transactional database (customers, orders, order items,
  products, staff, stores) in SQL Server
- **`2-data-warehouse-queries/`**: a star-schema sales data mart (`Fact_Sale` at the
  grain of one row per order line, with `Dim_Customer`, `Dim_Date`, `Dim_Product`,
  `Dim_Staff`, `Dim_Store`)
- **`3-ssis-etl/`**: full SQL Server Integration Services (SSIS) project orchestrating
  the ETL from the transactional database into the data warehouse
- **`4-ssrs-reports/`**: SQL Server Reporting Services (SSRS) project with 4 parameterised
  reports (sales by year, sales by store, sales by year and product, top 10 products),
  plus the underlying SQL and exported result sets
- **`5-sql-vs-cql/`**: the same analytical queries written both in SQL (against the
  relational warehouse) and Cypher/CQL (against an equivalent Neo4j graph model), with
  screenshots of the Neo4j graph model and query results
- **`DataStorage_Group_Report.docx`**: the full written report

## Key findings

- Sales peaked in 2017, with a noticeable decline in 2018 flagged for further investigation
- A small set of products accounts for a disproportionate share of total sales (per the
  Top Products report)
- **Relational vs. graph**: the relational data warehouse is better suited to structured,
  large-aggregate reporting (total sales by year, by store, by product); the graph model
  is better suited to relationship-heavy queries (e.g. staff performance, customer
  connections) that would require multiple joins in SQL but are a direct traversal in Cypher

## Tech stack

SQL Server · SSIS · SSRS · Tableau · Neo4j (Cypher/CQL)

## Running it yourself

1. Restore/build the source database using the scripts in
   `1-bikestores-sql-server-sample-database/`
2. Create the warehouse schema from `2-data-warehouse-queries/Create_BikeStoresDW_Database.sql`,
   then run the `Dim_*`/`Fact_Sale` scripts
3. Open `3-ssis-etl/Lamah_Gohar_Omole_BikeStore_ETL/Lamah_Gohar_Omole_BikeStore_ETL.sln` in
   Visual Studio (with SSIS project tools installed) to run the ETL
4. Open `4-ssrs-reports/BikeStores_Reports_Lamah_Omole_Ali_SSRS/BikeStores_Reports_Lamah_Omole_Ali.sln`
   to view/run the SSRS reports (data source points at `.\SQLEXPRESS;Initial Catalog=BikeStoresDW`,
   so update this in the project if your SQL Server instance is named differently)
5. For the graph side, load the same data into Neo4j and compare against the Cypher
   queries in `5-sql-vs-cql/`

## Notes

All connection strings use Windows Integrated Security (no stored credentials). Visual
Studio build artifacts (`.vs/`, `bin/`, `obj/`) are excluded, since these regenerate
automatically when you open the solution.
