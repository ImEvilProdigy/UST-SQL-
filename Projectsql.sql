create database project;
use project;
create table products(product_id Int primary key,product_name varchar(100),category varchar(50),
unit_price decimal(10,2)); -- creating table products

insert into products values(101,'Laptop','Electronics',500.00),
						(102,'Smartphone','Electronics',300.00),
						(103,'Headphone','Electronics',30.00),
                        (104,'Keyboard','Electronics',20.00),
                        (105,'Mouse','Electronics',15.00);
select*from products;

create table sales(sale_id int primary key,product_id int,quantity_sold int,sales_date date,total_price decimal(10,2),foreign key(product_id)references products(product_id)); -- creating table sales

insert into sales values(1,101,5,'2024-01-01',2500.00),
						(2,102,3,'2024-01-02',900.00),
                        (3,103,2,'2024-01-02',60.00),
						(4,104,4,'2024-01-03',80.00),
                        (5,105,6,'2024-01-03',90.00);

select*from sales;


-- highest unit price product name and unit price
select product_name, unit_price from products where unit_price=(select max(unit_price) from products); -- using max method
select product_name, unit_price from products where unit_price=(select unit_price from products order by unit_price desc limit 1); -- using sub queries i created a desending order and set a limit as 1 to get the highest value

-- retriving sales id and date using date format
select sale_id, date_format(sales_date,'%Y-%M-%D') from sales; -- retrive as 2025-jan-1st
select sale_id, date_format(sales_date,'%y-%m-%d') from sales; -- retrive as 25-01-1


-- total revenue of the products which comes under 'electronics' category
select sum(total_price) from sales where product_id in(select product_id from products where category='Electronics'); -- using sub queries i used sum to add all total price
delimiter //
create procedure getreven(In cat varchar(30))
begin
	select cat as category ,sum(s.total_price)as total_revenue from sales s join products p on s.product_id = p.product_id
	where p.category = cat;
end //delimiter ;
call getreven('Electronics');-- create a procedure to get a revenue by calling with that input varchar value

-- retriving product name category of "Electronic" in Ascending order 
select product_name ,category from products where category ='Electronics';-- using subquries I listed the electronics . I didnot create any special query for order because using it's actually shows value as order actualy
select product_name ,category from products where category in(select category from products order by category asc );-- here i declred a special sub quries in order to get the acending order list


-- to calculate the total number of quantity sold where category is "Electronics" 
select sum(quantity_sold) from sales where product_id in(select product_id from products where category='Electronics');

