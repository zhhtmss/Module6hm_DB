INSERT INTO customers (id, full_name, email, phone, gender, discount) VALUES
(1, 'Ivan Petrenko', 'ivan.petrenko@gmail.com', '+380501112233', 'Male', 5.00),
(2, 'Olena Shevchenko', 'olena.shev@gmail.com', '+380671234567', 'Female', 10.00),
(3, 'Andrii Kovalenko', 'andrii.kov@gmail.com', '+380931112244', 'Male', 0.00);

-- Employees
INSERT INTO employees (id, full_name, position, hire_date, gender, salary) VALUES
(1, 'Mykola Bondar', 'Sales Manager', '2022-03-15', 'Male', 18000.00),
(2, 'Iryna Melnyk', 'Senior Seller', '2021-06-01', 'Female', 22000.00),
(3, 'Oleh Tkachenko', 'Cashier', '2023-01-10', 'Male', 15000.00);

-- Products
INSERT INTO products (id, name, category, quantity, cost_price, selling_price, manufacturer) VALUES
(1, 'Laptop Lenovo IdeaPad 3', 'Electronics', 15, 18000.00, 22000.00, 'Lenovo'),
(2, 'Samsung Galaxy A34', 'Electronics', 25, 9000.00, 12000.00, 'Samsung'),
(3, 'Logitech Wireless Mouse', 'Accessories', 50, 400.00, 750.00, 'Logitech');

-- Sales
INSERT INTO sales (id, product_id, employee_id, customer_id, quantity, price, sale_date) VALUES
(1, 1, 1, 1, 1, 22000.00, '2024-11-10'),
(2, 2, 2, 2, 2, 24000.00, '2024-11-11'),
(3, 3, 3, 3, 3, 2250.00, '2024-11-12');