--JOINS--

--INNER JOIN--
select p.name as product_name, p.price, c.category_name
from products p
inner join categories c on p.category_id = c.category_id
where p.price > (select avg(price) from products);


--LEFT JOIN--
select c.category_name, p.name as product_name
from categories c
left join products p on c.category_id = p.category_id
where p.price < (select avg(price) from products);


--RIGHT JOIN--
select c.category_name, p.name as product_name
from categories c
right join products p on c.category_id = p.category_id
where c.category_name in (select category_name from categories where category_name like 'E%');


--FULL OUTER JOIN--
select c.name, c.email, o.order_date
from customers c
full join orders o on c.customer_id = o.customer_id
where c.email in (select email from customers where email like '%gmail.com');


--CROSS JOIN--
select p.name as product_name, c.category_name
from products p
cross join categories c
where p.stock_quantity > (select avg(stock_quantity) from products);


--All Aggregate functions with Having clause--
select c.category_name,
       count(p.product_id) as total_products,
       max(p.price) as max_price,
       min(p.price) as min_price,
       round(avg(p.price)) as average_price
from categories c
left join products p on c.category_id = p.category_id
group by category_name
having avg(p.price) > 0;