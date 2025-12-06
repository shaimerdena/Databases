--INDEX--

-- I. Create B-tree index and write select statement for index attribute;
create index idx_products_price on products(price);

select * from products where price between 50000 and 100000;

drop index idx_products_price;


-- 2. Create GIN (Generalized inverted idx) index and write select statement for index attribute (if your database haven't column with type for GIN index, add column);
alter table products add column tags text[];

update products
set tags = array['electronics', 'sale', 'popular']
where category_id = 1;

update products
set tags = array['book','bestseller']
where category_id = 3;

create index idx_products_tags on products using gin(tags);

select * from products where tags @> array['electronic'];

drop index idx_products_tags;


-- 3. Create Hash index and write select statement for index attribute;
create index  idx_email_hash on customers using hash(email);

select * from customers where email = 'shaimerden@gmail.com';

drop index idx_email_hash;


-- 4. Create BRIN (block range idx) index and write select statement for index attribute;
create index idx_products_price_brin on products using brin(price);

select * from products where price between 20000 and 200000;

drop index idx_products_price_brin;


-- 5. Create GiST (generalized search tree) index and write select statement for index attribute (if your database haven't column with type for GiST index, add column);
alter table products
add column price_range int4range;

update products
set price_range = int4range(
    (price - 1000)::int,
    (price + 1000)::int
)
where category_id = 1;

create index idx_product_price_range_gist on products using gist(price_range);

SELECT * FROM products
WHERE price_range && int4range(10000, 100000);

drop index idx_product_price_range_gist;


-- 6. Show all indexes of a database
select * from pg_indexes;