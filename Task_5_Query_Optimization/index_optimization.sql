
-- BEFORE INDEXING

EXPLAIN ANALYZE
SELECT * FROM products
WHERE product_name = 'Product_25000';

EXPLAIN ANALYZE
SELECT * FROM products
WHERE category = 'Electronics'
AND status = 'Inactive'
AND price = 100;

EXPLAIN ANALYZE
SELECT * FROM products
WHERE status = 'Inactive'
AND stock_quantity = 0;


-- B-TREE INDEX

CREATE INDEX idx_product_name
ON products USING BTREE(product_name);


-- COMPOSITE INDEX

CREATE INDEX idx_category_status_price
ON products(category, status, price);


-- PARTIAL INDEX

CREATE INDEX idx_inactive_stock
ON products(stock_quantity)
WHERE status = 'Inactive';


-- UPDATE STATISTICS

ANALYZE products;


-- AFTER INDEXING

EXPLAIN ANALYZE
SELECT * FROM products
WHERE product_name = 'Product_25000';

EXPLAIN ANALYZE
SELECT * FROM products
WHERE category = 'Electronics'
AND status = 'Inactive'
AND price = 100;

EXPLAIN ANALYZE
SELECT * FROM products
WHERE status = 'Inactive'
AND stock_quantity = 0;


-- CHECK CREATED INDEXES

SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'products';
