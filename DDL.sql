use practice;
create table product(
product_id int,
product_name varchar(25),
product_code char(5),
product_qty  int,
price double
);

-- ddl(data defination language) create ,drop ,truncate,alter=>modify,change,rename
-- alter add column---
alter table product add column company_name varchar(150);  -- add  last  column
alter table product add column ex_date date after product_name; -- specify column after provide column
alter table product add column package_date date first; -- add first column

-- alter rename  table rename  and column
-- table name
rename table user to users;
rename table product to products;
-- column name
alter table products rename column price to product_price;

 -- modify=> datatype   change => column name and datatype
 
 alter table products modify column product_id varchar(25);
 alter table products modify column  ex_date text; -- 65535
 -- change column name and datatype
 alter table products change column product_code  code varchar(10);
 alter table products change column product_price price float;
 
 desc products; -- table in column datatype
