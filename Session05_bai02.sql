create database session05_bai02;
use session05_bai02;

drop database session05_bai02;
drop table customers;

create table customers(
	customer_id int,
    full_name varchar(255),
    email varchar(255),
    city varchar(255),
    status enum('active','inactive')
);


insert into customers()
values('1','Nguyễn Văn A','a@gmail.com','Hà Nội','active'),
('2','Đặng Thanh Bình','binh@gmail.com','Hồ Chí Minh','active'),
('3','Đặng thị B','b@gmail.com','Hồ Chí Minh','active'),
('4','Trần thị c','c@gmail.com','Hà Nội','inactive'),
('5','Đặng Như Quỳnh','quynh@gmail.com','Hồ Chí Minh','active');

select * from customers;

select * from customers where city = 'Hồ Chí Minh';

select * from customers where status = 'active' and city = 'Hà Nội';

select * from customers order by full_name ASC;