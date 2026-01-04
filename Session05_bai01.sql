create database session05_bai01;
use session05_bai01;
drop database session05;
drop table products;
create table products(
	product_id int ,
    product_name varchar(2550),
    price decimal(10,2),
    stock int,
    status enum('active','inactive')
);
insert into products()
values('1','Quần áo','80000',2,'active'),
('2','hoa quả','40000',5,'inactive'),
('3','giày dép','9000000',4,'active'),
('4','đồ gia dụng','120000',2,'inactive'),
('5','Thiết bị điện tử','8000000',2,'active');

select * 
from products;

select * 
from products
where status = 'active';

select *
from products
where price > '1000000';

select *
from products
where status = 'active' 
order by price ASC;
