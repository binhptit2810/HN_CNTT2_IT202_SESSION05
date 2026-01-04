CREATE DATABASE session05_bai04;
USE session05_bai04;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    price DECIMAL(10,2),
    stock INT,
    sold_quantity INT,
    status ENUM('active','inactive')
);

INSERT INTO products
VALUES
(1,'Quan ao',80000,20,150,'active'),
(2,'Hoa qua',40000,50,90,'inactive'),
(3,'Giay dep',9000000,10,300,'active'),
(4,'Do gia dung',120000,15,70,'inactive'),
(5,'Thiet bi dien tu',8000000,5,250,'active'),
(6,'Sach',120000,40,180,'active'),
(7,'Balo',450000,25,130,'active'),
(8,'Dong ho',2500000,8,220,'active'),
(9,'Tai nghe',1500000,12,200,'active'),
(10,'Ban phim',900000,18,160,'active'),
(11,'Chuot',500000,30,140,'active'),
(12,'Loa',1800000,6,110,'inactive');

SELECT * FROM products;

-- Lay 10 san pham ban chay nhat
SELECT *
FROM products
ORDER BY sold_quantity DESC
LIMIT 10;

-- Lay 5 san pham ban chay tiep theo
SELECT *
FROM products
ORDER BY sold_quantity DESC
LIMIT 10, 5;

-- Danh sach san pham gia < 2.000.000, sap xep theo so luong ban giam dan
SELECT *
FROM products
WHERE price < 2000000
ORDER BY sold_quantity DESC;
