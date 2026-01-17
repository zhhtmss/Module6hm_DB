SELECT id, name, quantity FROM products WHERE id = 1;

SELECT id, name, quantity FROM products;

SELECT 
    s.id,
    p.name as товар,
    s.quantity,
    s.price,
    e.full_name as продавець,
    c.full_name as покупець,
    s.sale_date
FROM sales s
JOIN products p ON s.product_id = p.id
JOIN employees e ON s.employee_id = e.id
JOIN customers c ON s.customer_id = c.id;