--Data manipulation Language foundation, basic SQL overview, principles of data manipulation--

--Column and table aliases--
SELECT c.name AS customer_name,
       (SELECT COUNT(*)
        FROM orders o
        WHERE o.customer_id = c.customer_id) AS order_count
FROM customers c;

--BETWEEN--
select p.name, p.price
from products p
where p.price between
    (select min(price) from products)
and (select max(price) from products);

--IN--
select t.name, t.email
from customers t
where t.customer_id in (
    select b.customer_id
    from orders b
    where b.order_id < 5
);

--LIKE--
select g.name
from products g
where g.category_id in (
    select c.category_id
    from categories c
    where c.category_name like 'Elec%'
);

--EXIST--
select s.name, s.email
from customers s
where exists(
    select *
    from orders o
    where o.customer_id = s.customer_id
);

--ALL--
SELECT a.product_id, a.price
FROM orderitems a
WHERE a.price <> ALL (
    SELECT c.price
    FROM products c
);

--ANY--
SELECT a.product_id, a.price
FROM orderitems a
WHERE a.price > any (
    SELECT c.price
    FROM products c
);

--NOT--
select c.name
from customers c
where c.customer_id not in(
    select o.customer_id from orders o
);

--ORDER BY ASC AND DESC--
SELECT c.category_name,
       (SELECT SUM(p.stock_quantity)
        FROM products p
        WHERE p.category_id = c.category_id) AS total_stock
FROM categories c
ORDER BY total_stock ASC;


SELECT c.category_name,
       (SELECT SUM(p.stock_quantity)
        FROM products p
        WHERE p.category_id = c.category_id) AS total_stock
FROM categories c
ORDER BY total_stock DESC;

--additional--
select c order_date
from orders c
where c.order_id in(
    select b.order_id from
    orderitems b
    where b.order_id = c.order_id
);