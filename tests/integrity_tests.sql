-- Test 1: Verify required customer name
-- Expected: INSERT is rejected because name is NOT NULL
INSERT INTO customers (id, name, email, country, status)
VALUES (99, NULL, 'test@example.com', 'Kenya', 'Active');

-- Test 2: Verify foreign key protection
-- Expected: INSERT is rejected because customer_id 999 does not exist
INSERT INTO orders (
    id, customer_id, product, quantity, unit_price, amount, total_amount
)
VALUES (
    999, 999, 'Test Product', 1, 100, 100, 100
);

-- Test 3: Verify no invalid customer record was inserted
SELECT *
FROM customers
WHERE id = 99;

-- Test 4: Verify no invalid order was inserted
SELECT *
FROM orders
WHERE id = 999;