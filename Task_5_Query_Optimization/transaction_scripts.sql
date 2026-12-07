
-- TRANSACTION 1: COMMIT
BEGIN;

UPDATE inventory
SET quantity = quantity - 2,
    last_updated = CURRENT_TIMESTAMP
WHERE product_id = 150
AND quantity >= 2
RETURNING *;

COMMIT;


-- TRANSACTION 2: ROLLBACK
BEGIN;

UPDATE inventory
SET quantity = quantity - 3,
    last_updated = CURRENT_TIMESTAMP
WHERE product_id = 150
AND quantity >= 3
RETURNING *;

ROLLBACK;


-- TRANSACTION 3: ROW LEVEL LOCKING
BEGIN;

SELECT *
FROM inventory
WHERE product_id = 150
FOR UPDATE;

UPDATE inventory
SET quantity = quantity - 1,
    last_updated = CURRENT_TIMESTAMP
WHERE product_id = 150
AND quantity >= 1
RETURNING *;

COMMIT;


-- CHECK FINAL INVENTORY
SELECT *
FROM inventory
WHERE product_id = 150;
