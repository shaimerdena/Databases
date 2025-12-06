--TRANSACTIONS--

--1.Create transaction with insert and update commands;
begin;

insert into products(name, price, stock_quantity, category_id, tags)
values ('Three Comrades', 3000.00, 70, 3, array['book', 'bestseller']);

update products
set price = 3500.00
where name = 'Three Comrades';

commit;


--2.Create transaction with rollback;
begin;

insert into customers(name, email, phone, address)
values('Yamal', 'shaimerden@gmail.com', '+77778444022', 'Baitursynov, 90');

rollback;


--3.Create transaction with rollback to savepoint;
begin;

insert into categories(category_name)
values ('template');

savepoint save1;

insert into categories(category_name)
values ('temp2 category');

rollback to save1;

commit;

delete from categories where category_name = 'template';


--4.Create transaction with insert, update and delete commands;
begin;

insert into products (name, price, stock_quantity, category_id)
values ('Milk', 1000.00, 20, 4);

update products
set price = 800.00
where name = 'Milk';

delete from products
where name = 'Milk';

commit;


--5.Create concurrent transactions with different commands.
begin;
update products set price = price + 500 where category_id = 1;
commit;