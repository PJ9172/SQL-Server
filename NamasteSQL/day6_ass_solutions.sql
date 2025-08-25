alter table employee 
add dob date;

update employee
set dob = DATEADD(year, -1*emp_age, GETDATE());




--  1- write a query to print emp name , their manager name and diffrence in their age (in days)
--  for employees whose year of birth is before their managers year of birth
/*select a.emp_name as Employee_Name, b.emp_name as Manager_Name, 
case
	when DATEPART(year,a.dob) < DATEPART(year,b.dob) then DATEDIFF(day, a.dob, b.dob) 
end  as Days_Difference
from employee a
inner join employee b on a.manager_id = b.emp_id;
*/
-- Better Solution:
select a.emp_name as Employee, b.emp_name as Manager, DATEDIFF(day, a.dob, b.dob) as Days_Diff
from employee a
inner join employee b on a.manager_id = b.emp_id
where DATEPART(YEAR,a.dob) < DATEPART(YEAR,b.dob);




--  2- write a query to find subcategories who never had any return orders in the month of november (irrespective of years)
/*
select distinct o.sub_category,
case 
	when r.return_reason is null and DATENAME(month,o.order_date) = 'November' then  'Not Return In November'
	else 'Return In November'
end as Sub_categories_not_return_in_November
from orders o
left join returns r on o.order_id = r.order_id
order by o.sub_category
*/
-- Better Solution:
select o.sub_category
from orders o
left join returns r on o.order_id = r.order_id
where DATENAME(month, o.order_date) = 'November'
group by o.sub_category
having COUNT(r.order_id) = 0;




--  3- orders table can have multiple rows for a particular order_id when customers buys more than 1 product in an order.
--  write a query to find order ids where there is only 1 product bought by the customer.
select o.order_id, count(o.product_id) as Count_Of_Products
from orders o
group by o.order_id
having count(o.product_id) = 1
order by o.order_id;





--  4- write a query to print manager names along with the comma separated list(order by emp salary) of all employees directly reporting to him.
select a.emp_name as Manager_name, STRING_AGG(b.emp_name, ', ') within group(order by b.salary) as Emp_name
from employee a
inner join employee b on a.emp_id = b.manager_id
group by a.emp_name;




--  5- write a query to get number of business days between order_date and ship_date (exclude weekends). 
--  Assume that all order date and ship date are on weekdays only
--  Not Solved By me
select order_id,order_date,ship_date ,datediff(day,order_date,ship_date)-2*datediff(week,order_date,ship_date) as no_of_business_days
from 
orders



--  6- write a query to print 3 columns : category, total_sales and (total sales of returned orders)
select o.category, sum(o.sales) as Total_Sales, sum(
	case 
		when r.return_reason is not null then o.sales
	end
) as Total_Return_Sales
from orders o
left join returns r on o.order_id = r.order_id
group by o.category




--  7- write a query to print below 3 columns
--  category, total_sales_2019(sales in year 2019), total_sales_2020(sales in year 2020)
select 
category , 
sum(case when datepart(year,order_date)=2019 then sales end) as Total_Sales_2019,
sum(case when datepart(year,order_date)=2020 then sales end) as Total_Sales_2020
from orders
group by category




--  8- write a query print top 5 cities in west region by average no of days between order date and ship date.
select top 5 city,
avg(datediff(day,order_date,ship_date)) as Avg_Days
from orders
where region = 'West'
group by city
order by Avg_Days desc





--  9- write a query to print emp name, manager name and senior manager name (senior manager is manager's manager)
select a.emp_name as Employee, b.emp_name as Manager, c.emp_name as Senior_Manager
from employee a
inner join employee b on a.manager_id = b.emp_id
inner join employee c on b.manager_id = c.emp_id