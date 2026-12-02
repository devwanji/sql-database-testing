-- Test 1: Check for orphan orders
SELECT o.id, o.customer_id
FROM orders AS o
LEFT JOIN customers AS c
    ON o.customer_id = c.id
WHERE c.id IS NULL;

-- Test 2: Check for invalid order values
SELECT id, quantity, unit_price, total_amount
FROM orders
WHERE quantity <= 0
   OR unit_price < 0
   OR total_amount < 0;

-- Test 3: Verify order total calculations
SELECT id, quantity, unit_price, total_amount
FROM orders
WHERE quantity * unit_price <> total_amount;

-- Test 4: Verify expected record counts
SELECT
    (SELECT COUNT(*) FROM customers) AS customer_count,
    (SELECT COUNT(*) FROM orders) AS order_count;

-- Test 5: Verify orders and customers with orders
SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT customer_id) AS customers_with_orders
FROM orders;