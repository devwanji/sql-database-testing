-- Test 1: Verify all customers are present
SELECT *
FROM customers
ORDER BY id;

-- Test 2: Check for duplicate customer emails
SELECT email, COUNT(*) AS duplicate_count
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;

-- Test 3: Check for customers without orders
SELECT c.id, c.name
FROM customers AS c
LEFT JOIN orders AS o
    ON c.id = o.customer_id
WHERE o.customer_id IS NULL;

-- Test 4: Check for missing customer emails
SELECT id, email
FROM customers
WHERE email IS NULL;