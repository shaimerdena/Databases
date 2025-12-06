--OPERATORS AND BUILT-IN FUNCTIONS SQL SCRIPT--

--Logical operator--
select c.name, c.price
from products c
where c.category_id in(
    select b.category_id
    from categories b
    where b.category_name like 'Elec%'
)
AND c.price > 500000;

--Comparison operator--
select c.name, c.email
from customers c
where customer_id in(
    select b.customer_id
    from orders b
    where b.order_date >= '2025-09-10'
);

--5 mathematical functions--
select
    p.name,
    ROUND(p.price, -3) AS rounded_price,
    CEIL(p.price / 1000) AS price_in_thousands,
    FLOOR(p.price / 1000) AS prices_floored,
    ABS(p.stock_quantity - 50) AS stock_diff,
    POWER(p.price, 1) AS price_to_power
from products p
where p.category_id in (
    select category_id from categories where category_name in ('Electronics', 'Shoes')
);

--random function--
select name
from products
where category_id = (
    select category_id from categories order by RANDOM() limit 1
);

--2 string functions--
select
    CONCAT(UPPER(name), ' - ', email) as customer_info
from customers
where customer_id in (
    select customer_id from orders where order_id <= 3
);

--data type formatting function--
select
    TO_CHAR(order_date, 'Month DD, YYYY') as formatted_date
from orders
where customer_id = (
    select customer_id from customers where name = 'Ayau'
);

--case--
select name,
    case
        when price > 300000 then 'Expensive'
        when price between 5000 and 300000 then 'Medium'
        else 'Cheap'
    end as price_category
from products
where category_id = (
    select category_id from categories where category_name = 'Electronics'
);

--NULLIF--
select
    NULLIF(price, 0) AS safe_price,
    name
from products
where product_id in (
    select product_id from orderitems where quantity > 1
);

--2 Array operators, 3 array functions--
with fav_categories as (
    select
        customer_id,
        array['Electronics', 'Books', 'Clothes'] as favorites
    from customers
)
select
    customer_id,
    favorites,
    ARRAY_LENGTH(favorites, 1) as total_favs,
    ARRAY_APPEND(favorites, 'Beauty') as updated_list,
    UNNEST(favorites) as each_fav
from fav_categories
where favorites @> array['Books'];


--check constraint--
alter table products
add constraint check_price_positive check (price > 0);


--Foreign key constraint with all options (restrict, cascade, set null, set default, no action)--
alter table orders
add constraint fk_customer
foreign key (customer_id) references customers(customer_id)
on delete cascade
on update set null;

alter table orderitems
add constraint fk_product
foreign key (product_id) references products(product_id)
on delete set default
on update no action;