--  1- write a query to get region wise count of return orders
select region,count(r.order_id) as Count_Return_orders
from orders o
inner join returns r on o.order_id = r.order_id
group by region;

--  2- write a query to get category wise sales of orders that were not returned
select category, sales
from orders o
left join returns r on o.order_id = r.order_id
where r.return_reason is null
group by category, sales
order by category;

--  3- write a query to print dep name and average salary of employees in that dep .
select d.dep_name, avg(e.salary)
from employee e
left join dept d on e.dept_id = d.dep_id
group by d.dep_name;

--  4- write a query to print dep names where none of the emplyees have same salary.
select d.dep_name
from employee e
full outer join dept d on e.dept_id = d.dep_id
group by d.dep_name
having count(e.salary) = count(distinct e.salary)

--  5- write a query to print sub categories where we have all 3 kinds of returns (others,bad quality,wrong items)
/*select o.sub_category, r.return_reason
from orders o
inner join returns r on o.order_id = r.order_id
where r.return_reason in ('Bad Quality', 'Others', 'Wrong Items')
group by o.sub_category, r.return_reason
order by o.sub_category
*/

select o.sub_category
from orders o
inner join returns r on o.order_id = r.order_id
group by o.sub_category
having count(distinct r.return_reason) = 3;

--  6- write a query to find cities where not even a single order was returned.
/*select distinct o.city, r.return_reason
from orders o
left join returns r on o.order_id = r.order_id
where r.return_reason is null
*/
select o.city
from orders o
left join returns r on o.order_id = r.order_id
group by city
having count(r.return_reason) = 0;

--  7- write a query to find top 3 subcategories by sales of returned orders in east region
select top 3 o.sub_category
from orders o
inner join returns r on o.order_id = r.order_id
where o.region = 'East'
order by sales desc


--  8- write a query to print dep name for which there is no employee
select d.dep_name
from employee e
right join dept d on e.dept_id = d.dep_id
where e.emp_name is null;


--  9- write a query to print employees name for dep id is not avaiable in dept table
select e.emp_name
from employee e
left outer join dept d on e.dept_id = d.dep_id
where d.dep_id is null;