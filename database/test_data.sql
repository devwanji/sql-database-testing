INSERT INTO customers (id, name, email, country, status)
VALUES
    (1, 'Alice', 'alice@test.com', 'Kenya', 'Active'),
    (2, 'Brian', 'brian@test.com', 'Uganda', 'Active'),
    (3, 'Carol', 'carol@test.com', 'Kenya', 'Inactive'),
    (4, 'David', 'david@test.com', 'Tanzania', 'Active');

INSERT INTO orders (
    id, customer_id, product, quantity, unit_price, amount, total_amount
)
VALUES
    (101, 1, 'Laptop', 1, 80000, 80000, 80000),
    (102, 1, 'Mouse', 2, 1250, 2500, 2500),
    (103, 2, 'Keyboard', 1, 5000, 5000, 5000),
    (104, 3, 'Monitor', 1, 30000, 30000, 30000);