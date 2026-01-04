CREATE DATABASE session05_bai05;
USE session05_bai05;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATETIME,
    total_amount DECIMAL(12,2),
    status ENUM('pending','completed','cancelled')
);

INSERT INTO orders
VALUES
(1,'2025-01-01 08:00:00',500000,'completed'),
(2,'2025-01-02 09:00:00',1200000,'pending'),
(3,'2025-01-03 10:00:00',300000,'completed'),
(4,'2025-01-04 11:00:00',900000,'cancelled'),
(5,'2025-01-05 12:00:00',1500000,'pending'),
(6,'2025-01-06 13:00:00',700000,'completed'),
(7,'2025-01-07 14:00:00',2000000,'pending'),
(8,'2025-01-08 15:00:00',450000,'completed'),
(9,'2025-01-09 16:00:00',800000,'cancelled'),
(10,'2025-01-10 17:00:00',1100000,'pending'),
(11,'2025-01-11 18:00:00',600000,'completed'),
(12,'2025-01-12 19:00:00',950000,'pending'),
(13,'2025-01-13 20:00:00',1300000,'completed'),
(14,'2025-01-14 21:00:00',750000,'pending'),
(15,'2025-01-15 22:00:00',1600000,'completed');

-- Trang 1: 5 don hang moi nhat 
SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC
LIMIT 5;
-- Trang 2: 5 don hang tiep theo
SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 5;
-- Trang 3: 5 don hang tiep theo
SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 10;
