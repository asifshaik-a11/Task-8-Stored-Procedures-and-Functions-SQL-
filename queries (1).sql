CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL
);

INSERT INTO Products (product_name, price, stock_quantity) VALUES
('Laptop', 1200.00, 50),
('Mouse', 25.50, 200),
('Keyboard', 75.00, 150),
('Monitor', 300.00, 80);
-- Change the statement delimiter temporarily to allow semicolons inside the procedure body
DELIMITER //

CREATE PROCEDURE GetProductDetails (
    IN p_product_id INT
)
BEGIN
    SELECT 
        product_name, 
        price
    FROM 
        Products
    WHERE 
        product_id = p_product_id;
END //

-- Restore the statement delimiter back to the default
DELIMITER ;
CALL GetProductDetails(1);
-- Change the statement delimiter temporarily
DELIMITER //

CREATE FUNCTION CalculateTotalValue (
    p_product_id INT
)
RETURNS DECIMAL(15, 2)
DETERMINISTIC 
-- DETERMINISTIC is used here because the function will always return the same result
-- for the same input parameters and data in the table.
BEGIN
    DECLARE total_value DECIMAL(15, 2);
    
    SELECT 
        price * stock_quantity INTO total_value
    FROM 
        Products
    WHERE 
        product_id = p_product_id;
        
    RETURN total_value;
END //

-- Restore the statement delimiter
DELIMITER ;
SELECT CalculateTotalValue(1) AS TotalInventoryValue;
