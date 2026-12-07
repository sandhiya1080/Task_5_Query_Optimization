
CREATE TABLE IF NOT EXISTS products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price NUMERIC(10,2),
    stock_quantity INT,
    status VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products
(product_name, category, price, stock_quantity, status)
SELECT
    'Product_' || i,
    CASE
        WHEN i % 4 = 0 THEN 'Electronics'
        WHEN i % 4 = 1 THEN 'Clothing'
        WHEN i % 4 = 2 THEN 'Furniture'
        ELSE 'Books'
    END,
    (100 + (i % 5000))::NUMERIC(10,2),
    (i % 100),
    CASE WHEN i % 5 = 0 THEN 'Inactive'
         ELSE 'Active' END
FROM generate_series(1, 50000) AS i
WHERE NOT EXISTS (SELECT 1 FROM products);

CREATE TABLE IF NOT EXISTS inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT UNIQUE REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity >= 0),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO inventory (product_id, quantity)
SELECT product_id, stock_quantity
FROM products
ON CONFLICT (product_id) DO NOTHING;

ANALYZE products;
ANALYZE inventory;

