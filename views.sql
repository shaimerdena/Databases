--VIEWS--

-- 1 Create any simple view for your database;
create view electronics as
    select * from products
    where category_id = 1;

select * from electronics;


-- 2. Create view with local check option;
create view stock as
    select * from products
    where stock_quantity > 30;

create view enough_stock_quantity as
    select * from stock
    where stock_quantity > 30
    with local check option;

select * from enough_stock_quantity;


-- 3. Create view with cascaded check option;
create view clothes as
    select * from products
    where category_id = 2;

create view affordable_clothes as
    select * from clothes
    where price <= 10000
    with cascaded check option;

select * from affordable_clothes;


-- 4. Create materialized view with no data and do all steps for loading data into the view;
create materialized view product_stats as
    select category_id, avg(price) as average_price, count(*) as total_items from products
    group by category_id
    with no data;

refresh materialized view product_stats;

select * from product_stats;


-- 5. Change the defining query of a view;
create or replace view affordable_clothes as
    select name, price, stock_quantity
    from clothes
    where price > 50000
    with cascaded check option;

select * from affordable_clothes;


-- 6. Change the definition of a view;
alter view affordable_clothes
    rename to expensive_clothes;

select * from expensive_clothes;


-- 7. Remove an existing simple view;
drop view electronics;
select * from electronics;


-- 8. Create updatable view and check it;
create view electronics as
    select * from products
    where category_id = 1
    with check option;

insert into electronics(name, price, category_id, tags)
values ('ONYX BOOX Note Air 4 C', 264970.00, 1, ARRAY['electronic book', 'expensive']);

update electronics
set price_range  = int4range(
    (price - 2000) :: int,
    (price + 2000) :: int
) where price > 10000;

select * from electronics;


-- 9. Create a simple role, then create roles with login and createrole privilege;
create role user1;
create role user2 login password 'qwerty123';
create role admin2 login password 'admin123' createrole;


-- 10. Create a group role
create role managers nologin;
grant managers to user2;
grant managers to admin2;