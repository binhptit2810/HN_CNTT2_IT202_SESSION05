create database session05_bai03;
use session05_bai03;
 drop database session05_bai03;
drop table orders;
create table orders(
	order_id int,
    customer_id int,
    total_amount decimal(10,2),
    order_date date,
    status enum('pending','completed','cancelled')
);

insert into orders()
values('1','1','100000','2006-10-10','cancelled'),
('2','2','400000','2006-4-05','pending'),
('3','3','6000000','2006-10-1','completed'),
('4','4','8000000','2006-10-10','cancelled'),
('5','5','9000000','2006-1-10','completed');

select * from orders;
select * from orders where status ='completed';


select * from orders where total_amount > '5000000';

select * from orders limit 5;

select * from orders where status = 'completed' order by total_amount desc;