--  1- write a update statement to update city as null for order ids :  CA-2020-161389 , US-2021-156909
update orders
set city = null
where order_id in ('CA-2020-161389', 'US-2021-156909');

--  2- write a query to find orders where city is null (2 rows)
select *
from orders
where order_id in ('CA-2020-161389', 'US-2021-156909');

--  3- write a query to get total profit, first order date and latest order date for each category
select category, order_date, ship_date , sum(profit) as total_profit
from orders
group by category, order_date, ship_date

--  4- write a query to find sub-categories where average profit is more than the half of the max profit in that sub-category
select sub_category, avg(profit) as avg_profit, max(profit) as max_profit
from orders
group by sub_category
having avg(profit) > max(profit)/2

-- 5 - creating table exams
create table exams (
student_id int, 
subject varchar(20), 
marks int
);

--  inserting values
insert into exams values 
(1,'Chemistry',91),(1,'Physics',91),(1,'Maths',92)
,(2,'Chemistry',80),(2,'Physics',90)
,(3,'Chemistry',80),(3,'Maths',80)
,(4,'Chemistry',71),(4,'Physics',54)
,(5,'Chemistry',79);

--  write a query to find students who have got same marks in Physics and Chemistry.
select student_id,marks
from exams
where subject in ('Physics', 'Chemistry')
group by student_id,marks
having count(1) = 2;

--  6- write a query to find total number of products in each category.
select category, count(distinct product_name) as Total_number_of_Products
from orders
group by category;

--  7- write a query to find top 5 sub categories in west region by total quantity sold
select top 5 sub_category, sum(quantity) as Total_Quantity
from orders
where region = 'West'
group by sub_category
order by Total_Quantity desc;

--  8- write a query to find total sales for each region and ship mode combination for orders in year 2020
select region,ship_mode, sum(sales) as Total_Sales
from orders
where order_date < '2020-12-31' and order_date > '2020-01-01' 
group by region,ship_mode;