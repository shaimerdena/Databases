--INSERTING DATA--

INSERT INTO customers(name, email, phone, address) values
('Ayau', 'shaimerden@gmail.com', '+77777777777', 'Green Street, 78'),
('Ben', 'ben_dany@outlook.com', '+77078654312', 'Wales Street, 88'),
('Nari', 'naririr@gmail.com', '+78780000000', 'Green Street, 103'),
('Anna', 'anna_federovna@outlook.com', '+955944421', 'Hall Street, 77'),
('Sasha', 'aleksandr@gmail.com', '+885758748', 'Yellow Street, 2'),
('Lora', 'lorrraaa@gmail.com', '+857487528', 'White Street, 12'),
('Aisha', 'kudaibergen@outlook.com', '+77785487777', 'Blue Street, 99'),
('Tom', 'tom@gmail.com', '+77712345678', 'Red Street, 45')
;

insert into categories(category_name)  values
('Electronics'),
('Clothes'),
('Books'),
('Food'),
('Shoes'),
('Sports'),
('Beauty'),
('Games')
;


insert into products(name, price, stock_quantity, category_id) values
('Iphone 17', 700000.00, 100, 1),
('Macbook M4', 2290000.99, 50, 1),
('Qazaq IT community t-shirt', 10000.00, 120, 2),
('Crime and Punishment', 2500.00, 75, 3),
('Chocolate', 860.70, 100, 4),
('Adidas Superstar x Neighborhood - Grey in', 65000.00, 25, 5),
('Yoga mat', 9990.99, 50, 6),
('Chanel perfume', 99900.90, 60, 7),
('Saint Laurent blazer', 1570950.00, 10, 2)
;

insert into orders(order_date, customer_id) values
 ('2025-05-05', 1),
 ('2025-07-23', 2),
 ('2025-09-15', 3),
 ('2025-09-17', 4),
 ('2025-09-20', 5),
 ('2025-09-25', 6),
 ('2025-09-25', 7)
;

insert into orderitems(order_id, product_id, quantity, price) values
(1, 2, 1, 2000000.00),
(2, 5, 10, 900.00),
(3, 3, 2, 9990.90),
(4, 4, 1, 2390.00),
(5, 1, 2, 790000.00),
(6, 6, 1, 66000.00),
(7, 8, 1, 100000.00)
;

--adding a column--
alter table customers add column email varchar(100);

--adding unique constraint--
alter table customers add constraint unique_email unique (email);

--adding foreign key constraints--
alter table products
add constraint fk_category foreign key (category_id) references categories(category_id);

alter table orders
add constraint fk_customer foreign key(customer_id) references customers(customer_id);

alter table orderitems
add constraint fk_product foreign key(product_id) references products(product_id);

alter table orderitems
add constraint fk_order foreign key(order_id) references orders(order_id);

--adding default value--
alter table products
alter column stock_quantity set default 0;

--inserting default value--
insert into products(name, price, category_id)
values ('x62 Thinkpad', 250000, 1);