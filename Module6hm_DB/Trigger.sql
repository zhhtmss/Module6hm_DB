--CREATE TRIGGER trg_update_product_quantity
--sales
--AFTER INSERT
--AS
--BEGIN
--    UPDATE p
--    SET p.quantity = p.quantity - i.quantity
--    FROM products p
--    INNER JOIN inserted i ON p.id = i.product_id;
--END;
--GO;
--for homework
CREATE TRIGGER trg_product_insert
ON products
INSTEAD OF INSERT
AS
BEGIN
    UPDATE p
    SET p.quantity = p.quantity + i.quantity
    FROM products p
    INNER JOIN inserted i ON 
        p.name = i.name AND
        p.category = i.category AND
        p.cost_price = i.cost_price AND
        p.selling_price = i.selling_price AND
        p.manufacturer = i.manufacturer
    
    INSERT INTO products (name, category, quantity, cost_price, selling_price, manufacturer)
    SELECT name, category, quantity, cost_price, selling_price, manufacturer
    FROM inserted i
    WHERE NOT EXISTS (
        SELECT 1 FROM products p 
        WHERE p.name = i.name AND
              p.category = i.category AND
              p.cost_price = i.cost_price AND
              p.selling_price = i.selling_price AND
              p.manufacturer = i.manufacturer
    )
END;
GO


CREATE TRIGGER trg_employee_delete
ON employees
AFTER DELETE
AS
BEGIN
    INSERT INTO employee_archive (id, full_name, position, hire_date, gender, salary)
    SELECT id, full_name, position, hire_date, gender, salary
    FROM deleted
END;
GO

CREATE TRIGGER trg_check_sellers
ON employees
AFTER INSERT
AS
BEGIN
    DECLARE @seller_count INT
    
    SELECT @seller_count = COUNT(*)
    FROM employees
    WHERE LOWER(position) IN ('seller', 'ןנמהאגוצü', 'salesperson')
    
    IF @seller_count > 6
    BEGIN
        ROLLBACK TRANSACTION
    END
END;