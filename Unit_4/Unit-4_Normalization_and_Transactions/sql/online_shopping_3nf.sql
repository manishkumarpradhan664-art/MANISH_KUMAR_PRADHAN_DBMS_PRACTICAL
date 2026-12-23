-- UNIT 4: Online Shopping - normalization and transaction management
-- Student: Aditya Mohan | ERP: RU-25-10087
-- Target: MySQL 8.0.16+

CREATE DATABASE IF NOT EXISTS online_shopping_aditya;
USE online_shopping_aditya;

DROP TABLE IF EXISTS Order_Item;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS Customer;

-- 3NF design. Stock_Qty is included to demonstrate inventory updates.
CREATE TABLE Customer (
    Customer_ID      INT PRIMARY KEY,
    Customer_Name    VARCHAR(100) NOT NULL,
    Customer_Address VARCHAR(200) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Product (
    Product_ID   INT PRIMARY KEY,
    Product_Name VARCHAR(120) NOT NULL,
    Price        DECIMAL(10,2) NOT NULL,
    Stock_Qty    INT UNSIGNED NOT NULL,
    CONSTRAINT chk_product_price CHECK (Price >= 0)
) ENGINE=InnoDB;

CREATE TABLE Orders (
    Order_ID    INT PRIMARY KEY,
    Customer_ID INT NOT NULL,
    Order_Date  DATE NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (Customer_ID)
        REFERENCES Customer(Customer_ID) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE Order_Item (
    Order_ID   INT NOT NULL,
    Product_ID INT NOT NULL,
    Quantity   INT UNSIGNED NOT NULL,
    Unit_Price DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (Order_ID, Product_ID),
    CONSTRAINT chk_order_item_quantity CHECK (Quantity > 0),
    CONSTRAINT chk_order_item_price CHECK (Unit_Price >= 0),
    CONSTRAINT fk_order_item_order FOREIGN KEY (Order_ID)
        REFERENCES Orders(Order_ID) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_order_item_product FOREIGN KEY (Product_ID)
        REFERENCES Product(Product_ID) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO Customer VALUES
(1, 'Aarav Sharma', 'Raipur, Chhattisgarh'),
(2, 'Diya Verma', 'Bhilai, Chhattisgarh'),
(3, 'Kabir Singh', 'Durg, Chhattisgarh');

INSERT INTO Product VALUES
(101, 'Wireless Mouse', 650.00, 20),
(102, 'USB Keyboard', 950.00, 15),
(103, 'Laptop Stand', 1200.00, 10),
(104, 'USB-C Hub', 1500.00, 8);

INSERT INTO Orders VALUES
(5001, 1, '2026-10-12'),
(5002, 2, '2026-10-13');

INSERT INTO Order_Item VALUES
(5001, 101, 2, 650.00),
(5001, 103, 1, 1200.00),
(5002, 102, 1, 950.00);

-- Check the final normalized relations.
SELECT * FROM Customer;
SELECT * FROM Product;
SELECT * FROM Orders;
SELECT * FROM Order_Item;

-- PURCHASE TRANSACTION: create a new order, add an item, and reduce stock atomically.
-- The sample product 101 has enough stock for this two-unit purchase.
START TRANSACTION;
INSERT INTO Orders (Order_ID, Customer_ID, Order_Date)
VALUES (5003, 3, CURRENT_DATE());
INSERT INTO Order_Item (Order_ID, Product_ID, Quantity, Unit_Price)
VALUES (5003, 101, 2, 650.00);
UPDATE Product
SET Stock_Qty = Stock_Qty - 2
WHERE Product_ID = 101 AND Stock_Qty >= 2;
-- Verify order and stock within the transaction before committing.
SELECT * FROM Orders WHERE Order_ID = 5003;
SELECT * FROM Order_Item WHERE Order_ID = 5003;
SELECT Product_ID, Product_Name, Stock_Qty FROM Product WHERE Product_ID = 101;
COMMIT;

-- ROLLBACK demonstration: temporary stock change is cancelled.
START TRANSACTION;
UPDATE Product SET Stock_Qty = Stock_Qty - 1 WHERE Product_ID = 102;
SELECT Product_ID, Stock_Qty FROM Product WHERE Product_ID = 102;
ROLLBACK;
SELECT Product_ID, Stock_Qty FROM Product WHERE Product_ID = 102;

-- SAVEPOINT demonstration: undo only the second change, then commit the first change.
START TRANSACTION;
UPDATE Product SET Stock_Qty = Stock_Qty - 1 WHERE Product_ID = 103;
SAVEPOINT after_first_stock_change;
UPDATE Product SET Stock_Qty = Stock_Qty - 2 WHERE Product_ID = 104;
ROLLBACK TO SAVEPOINT after_first_stock_change;
COMMIT;
SELECT Product_ID, Product_Name, Stock_Qty FROM Product ORDER BY Product_ID;
