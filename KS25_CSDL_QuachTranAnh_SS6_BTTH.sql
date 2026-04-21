create database ss6btth;
use ss6btth;
create table customers(
id int primary key auto_increment,
name varchar(50) not null
);
create table hotels(
id int primary key,
ranking int not null,
name varchar(50) not null
);
create table orders(
customer_id int,
foreign key (customer_id) references customers (id),
hotel_id int,
foreign key (hotel_id) references hotels (id),
order_id int primary key,
stats varchar(50) not null,
total_spent decimal(10,2) not null
);
INSERT INTO customers (name)
VALUES 
('Nguyễn Văn A'), ('Trần Thị B'), ('Lê Văn C'), ('Phạm Minh D'), ('Hoàng Gia E'),
('Vũ Hải F'), ('Đặng Thu G'), ('Bùi Quang H'), ('Đỗ Thùy I'), ('Ngô Bảo K'),
('Lý Triều L'), ('Phan Nam M'), ('Trịnh Văn N'), ('Hồ Xuân O'), ('Trương Mỹ P'),
('Đinh Quang Q'), ('Lương Gia R'), ('Võ Văn S'), ('Diệp Lan T'), ('Cao Minh U');

INSERT INTO hotels (id,name,ranking)
VALUES 
(101,'Sheraton',5), 
(102,'InterContinental',5), 
(103,'Pullman',5), 
(104,'Park Hyatt',5), 
(105,'Marriott',5),
(106,'Novotel',4), 
(107,'Liberty Central',4), 
(108,'Muong Thanh',4), 
(109,'Vissai',4), 
(110,'Edenstar',4),
(111,'Ibis',3), 
(112,'A25 Hotel',3), 
(113,'Little Hanoi',3), 
(114,'Floral Hotel',3), 
(115,'Lavender',3),
(116,'RedDoorz Lux',4), 
(117,'Vinpearl Resort',5), 
(118,'FLC Luxury',5), 
(119,'Boutique Hotel',3), 
(120,'Rex Hotel',5);

INSERT INTO orders (order_id,customer_id,hotel_id,total_spent,stats)
VALUES 
(1,1,101,30000000,'COMPLETED'), 
(2,1,102,25000000,'COMPLETED'), 
(3,1,106,60000000,'COMPLETED'),                           
(4,2,103,55000000,'COMPLETED'),                             
(5,3,111,10000000,'COMPLETED'), 
(6,3,112,-2000000,'COMPLETED'), 
(7,4,117,70000000,'COMPLETED'),                           
(8,5,108,12000000,'COMPLETED'), 
(9,5,109,40000000,'COMPLETED'), 
(10,6,120,45000000,'COMPLETED'), 
(11,6,114,10000000,'COMPLETED'),
(12,7,111,5000000,'PENDING'),                                
(13,8,104,80000000,'COMPLETED'),                            
(14,9,105,15000000,'COMPLETED'), 
(15,9,117,40000000,'COMPLETED'),
(16,10,110,51000000,'COMPLETED'),                            
(17,11,115,20000000,'COMPLETED'),
(18,12,113,10000000,'COMPLETED'),
(19,1,119,5000000,'COMPLETED'),                               
(20,13,120,90000000,'COMPLETED');

select c.name as vip_customers,h.ranking,sum(total_spent) as total_paid
from customers as c inner join hotels as h inner join orders as o
on c.id = o.customer_id and h.id = o.hotel_id
where o.stats = 'completed'
group by vip_customers,h.ranking
having total_paid > 50000000
order by h.ranking desc, total_paid desc;

