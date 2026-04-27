create database minimart;
use minimart;

create table customers(
customer_id int primary key auto_increment ,
fullName varchar(50) not null,
phone varchar(20) not null unique,
address varchar(100) not null,
customer_type enum('normal', 'vip') not null default 'normal'
);

 create table products(
 product_id int primary key auto_increment,
 product_name varchar(50) not null,
 category varchar(20) not null,
 price decimal(10, 2) not null,
 stock int not null check (stock >= 0)
 );
 
 create table orders (
 order_id int primary key auto_increment,
 customer_id int not null,
 order_date datetime default current_timestamp,
 `status`  enum( 'completed', 'cancelled') not null default 'completed',
 foreign key (customer_id) references customers(customer_id)
 );
 
 create table order_details(
 detail_id int primary key auto_increment,
 order_id int not null,
 product_id int not null,
 quantity int not null CHECK (quantity > 0),
 total_price decimal(10, 2) not null,
 foreign key (order_id) references orders(order_id),
 foreign key (product_id) references products(product_id)
 );
 
INSERT INTO customers (fullName, phone, address, customer_type) VALUES
('Nguyen Van A', '0900000001', 'Ha Noi', 'vip'),
('Tran Thi B', '0900000002', 'Ha Noi', 'normal'),
('Le Van C', '0900000003', 'Hai Phong', 'vip'),
('Pham Thi D', '0900000004', 'Da Nang', 'normal'),
('Hoang Van E', '0900000005', 'HCM', 'normal'),
('Do Thi F', '0900000006', 'Hue', 'normal'), -- chưa mua
('Bui Van G', '0900000007', 'Can Tho', 'normal'); -- chưa mua

INSERT INTO products (product_name, category, price, stock) VALUES
('Milk', 'Food', 20000, 50),
('Bread', 'Food', 15000, 30),
('Apple', 'Food', 10000, 0), -- hết hàng
('Shampoo', 'Cosmetic', 120000, 20),
('Soap', 'Cosmetic', 25000, 40),
('Toothpaste', 'Cosmetic', 30000, 35),
('Notebook', 'Stationery', 10000, 100),
('Pen', 'Stationery', 5000, 200),
('Pencil', 'Stationery', 3000, 150),
('Eraser', 'Stationery', 2000, 80);

INSERT INTO orders (customer_id, status) VALUES
(1, 'completed'),
(2, 'completed'),
(3, 'cancelled'),
(1, 'completed'),
(4, 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
-- order 1 (2 sp)
(1, 1, 2, 40000),
(1, 2, 1, 15000),

-- order 2 (2 sp)
(2, 3, 1, 10000),
(2, 4, 1, 120000),

-- order 3 (2 sp - cancelled)
(3, 5, 2, 50000),
(3, 6, 1, 30000),

-- order 4 (3 sp)
(4, 1, 3, 60000),
(4, 7, 2, 20000),
(4, 8, 1, 5000),

-- order 5 (3 sp)
(5, 2, 2, 30000),
(5, 9, 3, 9000),
(5, 10, 1, 2000);

update products
set stock = stock - 5
where product_id = 1;


-- bài buổi 2
select product_name
from products
where category = 'nước giải khát' and
price >= 10000 and price <=50000
and stock > 0 ;

select customer_id, fullName, address
from customers
where fullName like 'Nguyen%' or address = 'ha noi';

select orders.order_id,
orders.order_date,
orders.`status`,
customers.fullName
from orders
join customers on customers.customer_id = orders.customer_id
order by orders.order_date desc;

select customers.fullName,
 orders.order_date,
 order_details.quantity,
 product.product_name,
 products.price 
 from orders 
 join customers on customers.customer_id = orders.customer_id
 join order_details on orders.order_id = order_details.order_id
 join products on products.product_id = order_details.product_id ;

select fullName, order_id 
from customers
left join orders on orders.customer_id = customers.customer_id
where order_id is null


















 
 
 