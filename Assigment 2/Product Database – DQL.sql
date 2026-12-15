-- Product Database – DQL Assignment --
create database Product;
use Product;

-- Create the product table --
create table products (
    product_id int primary key,
    product_name varchar(50),
    price decimal(10,2),
    quantity int,
    category varchar(30)
);

-- Insert 5 records --
insert into products(product_id, product_name, price, quantity, category)values
(101, 'Laptop', 55000, 10, 'Electronics'),(102, 'Mobile', 15000, 20, 'Electronics'),
(103, 'Chair', 2500, 15, 'Furniture'),(104, 'Table', 4500, 8, 'Furniture'),
(105, 'Headphones', 800, 25, 'Accessories');

select * from products;

-- Display products with price greater than 1000 --
select * from products where price > 1000;

-- Display products belonging to a particular category --
select * from products where category = 'Electronics';

-- Display products using BETWEEN (Optional) --
select * from products where price between 1000 and 10000;

-- Sort products by price in descending order (Optional) --
select * from products order by price desc;
