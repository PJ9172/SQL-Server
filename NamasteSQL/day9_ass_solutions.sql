-- 1- write a query to find premium customers from orders data. 
-- Premium customers are those who have done more orders than average no of orders per customer.
select * from orders
with no_of_orders_per_cust as(
	select customer_name, count(order_id) as no_of_orders
	from orders
	group by customer_name
)
select * from no_of_orders_per_cust
where no_of_orders > (select avg(no_of_orders) from no_of_orders_per_cust);


-- 2- write a query to find employees whose salary is more than average salary of employees in their department
select * from employee;
-- CTE
with avg_sal_per_dep as(
	select dept_id, avg(salary) avg_sal
	from employee
	group by dept_id
)
select e.* from employee e
inner join avg_sal_per_dep a on e.dept_id = a.dept_id
where salary > avg_sal;
-- Subquery
select e.* from employee e
inner join (select dept_id, avg(salary) as avg_sal from employee group by dept_id) a
on e.dept_id = a.dept_id
where salary > avg_sal;


-- 3- write a query to find employees whose age is more than average age of all the employees.
select * from employee
where emp_age > (select avg(emp_age) from employee);


-- 4- write a query to print emp name, salary and dep id of highest salaried employee in each department 
with emp as(
	select dept_id, max(salary) as high_sal from employee group by dept_id
)
select e.*
from employee e
inner join emp h on e.dept_id = h.dept_id
where salary = high_sal

-- 5- write a query to print emp name, salary and dep id of highest salaried overall
with high_sal as(
	select max(salary) max_sal
	from employee
)
select emp_name, salary, dept_id
from employee, high_sal
where max_sal = salary

-- 6- write a query to print product id and total sales of highest selling products (by no of units sold) in each category
select * from orders;

with total_quantity as (
	select category,product_id, sum(quantity) as total_quantity
	from orders
	group by category,product_id
),
total_sale as (
	select category, max(total_quantity) highest_sale
	from total_quantity
	group by category
)
select tq.* from total_quantity tq 
inner join total_sale ts on tq.total_quantity = ts.highest_sale