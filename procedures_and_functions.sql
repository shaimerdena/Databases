--PROCEDURES AND FUNCTIONS--

-- Create procedure with in, out, inout parameters;

create or replace procedure modifying_price(
    in prod_id int,
    inout multiplier numeric,
    out old_price numeric,
    out new_price numeric
)
language plpgsql
as $$
    begin
        select price into old_price from products where product_id = prod_id;
        new_price := old_price * multiplier;
        update products set price = new_price where product_id = prod_id;
        multiplier := multiplier + 0.1;
    end;
$$;

call modifying_price(1, 3.0, null, null);
select * from products where product_id = 1;
drop procedure modifying_price(int, numeric);


-- Create procedure with multiple sql statements;

create or replace procedure modifying(in prod_id int)
language plpgsql
as $$
    begin
        update products
        set price = price + 1000
        where product_id = prod_id;

        insert into products(name, price, stock_quantity, category_id)
        values ('Jlflfl', 1200, 12, 2);

        delete from products
        where name = 'Jlflfl';
    end;
$$;

call modifying(1);
select * from products;
drop procedure modifying(prod_id int);


-- Create functions with one parameter and multiple parameters;

create or replace function printing(in prod_id int)
returns text
language plpgsql
as $$
    declare
        print_text text;
    begin
        select product_id || '. ' || name || ' - ' || price
        into print_text
        from products
        where product_id = prod_id;

        return print_text;
    end;
$$;

select * from printing(2);
drop function printing(prod_id int);


create or replace function classify_products(
    in price1 numeric,
    in price2 numeric,
    in price3 numeric
)
returns table (name varchar, price numeric, category text)
language plpgsql
as $$
   begin
       return query
       select u.name,
           u.price,
           case
               when u.price < price1 then 'cheap'
               when u.price >= price1 and u.price < price2 then 'normal'
               when u.price >= price2 and u.price < price3 then 'expensive'
               else 'lux'
           end as category
       from products u;
    end;
$$;

select * from classify_products(50000, 100000, 1000000);
drop function classify_products(price1 numeric, price2 numeric, price3 numeric);


-- Create triggers;

create or replace function price_alert()
returns trigger
language plpgsql
as $$
begin
    if NEW.price < 10000 then
        raise notice 'Product % now has a low price: %', NEW.name, NEW.price;
    end if;

    return NEW;
end;
$$;

create trigger price_check
after update on products
for each row
execute function price_alert();

update products
set price = 9000
where product_id = 1;

update products
set price = 702500
where product_id = 1;


-- Create window functions;
select name, price, row_number() over (order by price desc) as rank_by_price from products;