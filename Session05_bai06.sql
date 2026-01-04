CREATE DATABASE session05_bai06;
USE session05_bai06;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    price DECIMAL(10,2),
    status ENUM('active','inactive')
);

INSERT INTO products VALUES
(1,'San pham A',500000,'active'),
(2,'San pham B',1200000,'active'),
(3,'San pham C',1800000,'inactive'),
(4,'San pham D',2500000,'active'),
(5,'San pham E',3000000,'active'),
(6,'San pham F',3500000,'active'),
(7,'San pham G',1500000,'active'),
(8,'San pham H',2200000,'active'),
(9,'San pham I',2800000,'inactive'),
(10,'San pham J',1000000,'active'),
(11,'San pham K',1700000,'active'),
(12,'San pham L',2600000,'active'),
(13,'San pham M',2900000,'active'),
(14,'San pham N',2000000,'active'),
(15,'San pham O',900000,'active'),
(16,'San pham P',1300000,'active'),
(17,'San pham Q',2400000,'inactive'),
(18,'San pham R',2700000,'active'),
(19,'San pham S',1600000,'active'),
(20,'San pham T',2100000,'active');

-- Dieu kien tim kiem:
-- status = 'active'
-- gia tu 1.000.000 den 3.000.000
-- sap xep theo gia tang dan
-- 10 san pham moi trang

-- Trang 1
SELECT *
FROM products
WHERE status = 'active'
  AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10 OFFSET 0;

-- Trang 2
SELECT *
FROM products
WHERE status = 'active'
  AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10 OFFSET 10;
