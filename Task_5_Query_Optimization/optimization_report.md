
# Query Index Tuning, Execution Plans & ACID Transactions

## 1. Project Overview
This project demonstrates SQL query optimization, index creation, execution plan analysis, and ACID transaction management using PostgreSQL.

## 2. Database Details
- Database: query_optimization_db
- DBMS: PostgreSQL 17
- Products records: 50,000
- Tables: products, inventory

## 3. Index Optimization

Three indexes were created:
1. B-Tree Index on product_name
2. Composite Index on category, status, price
3. Partial Index on stock_quantity for inactive products

## 4. Performance Comparison

| Query | Before (ms) | After (ms) |
|---|---:|---:|
| Product Name Search | 8.548 | 0.099 |
| Category and Status Search | 9.250 | 0.190 |
| Inactive Stock Search | 8.611 | 1.730 |

## 5. Execution Plan Analysis

Before indexing, PostgreSQL used Sequential Scan for all three queries.

After indexing:
- Product Name Search used Index Scan.
- Category and Status Search used Index Scan.
- Inactive Stock Search used Bitmap Index Scan and Bitmap Heap Scan.

The indexes improved query execution time.

## 6. ACID Transactions

### Atomicity
ROLLBACK cancelled the temporary stock update.

### Consistency
The inventory quantity constraint prevents negative stock.

### Isolation
SELECT FOR UPDATE locks the selected inventory row during the transaction.

### Durability
COMMIT permanently saved the stock update.

## 7. Final Result

The project successfully demonstrated index optimization, execution plan analysis, transaction handling, COMMIT, ROLLBACK, and row-level locking.
