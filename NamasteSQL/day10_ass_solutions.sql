-- 1- write a query to print 3rd highest salaried employee details for each department (give preferece to younger employee in case of a tie). 
-- In case a department has less than 3 employees then print the details of highest salaried employee in that department.
select * from employee;
with rank_cte as (
	select *,
	DENSE_RANK() over(partition by dept_id order by salary desc, emp_age) as rn
	from employee
),
emp_count as(
	select dept_id, count(emp_name) emp_count
	from employee
	group by dept_id
	having count(emp_name) < 3
)
select rc.*
from rank_cte rc
inner join emp_count ec on rc.dept_id = ec.dept_id
union all
select *
from rank_cte
where rn = 3;

-- 2- write a query to find top 3 and bottom 3 products by sales in each region.
with cte as(
	select region, product_id, sum(sales) total_sales
	from orders
	group by region, product_id
),
top_3 as(
	select *,
	RANK() over(partition by region order by total_sales desc) as top_rnk
	from cte
),
bottom_3 as(
	select *,
	RANK() over(partition by region order by total_sales) as top_rnk
	from cte
)
select * from top_3 where top_rnk <= 3
union all
select * from bottom_3 where top_rnk <= 3;

-- 3- Among all the sub categories..which sub category had highest month over month growth by sales in Jan 2020.
-- select distinct sub_category from orders;
with year_month as(
	select *, DATEPART(year,order_date) as Year, DATEPART(month,order_date) as Month
	from orders
),
sorted_data as(
	select sub_category, Year, Month, sum(sales) as current_sale
	from year_month
	where year = 2020
	group by sub_category, YEAR, Month
),
next_sale_cte as(
	select *,
	LAG(current_sale,1,current_sale) over(partition by sub_category order by Month) as prev_sale
	from sorted_data
),
growth_cte as(
	select *,
	((current_sale-prev_sale)/prev_sale) as growth
	from next_sale_cte
),
avg_grow_cte as(
	select sub_category, avg(growth) avg_growth
	from growth_cte
	group by sub_category
)
select sub_category
from avg_grow_cte
where avg_growth = (select max(avg_growth) from avg_grow_cte);

-- namastesql
with sbc_sales as (
select sub_category,format(order_date,'yyyyMM') as year_month, sum(sales) as sales
from orders
group by sub_category,format(order_date,'yyyyMM')
)
, prev_month_sales as (select *,lag(sales) over(partition by sub_category order by year_month) as prev_sales
from sbc_sales)
select  top 1 * , (sales-prev_sales)/prev_sales as mom_growth
from prev_month_sales
where year_month='202001'
order by mom_growth desc


-- 4- write a query to print top 3 products in each category by year over year sales growth in year 2020.
with agg_data as(
	select category, product_id, datepart(year,order_date) as year, sum(sales) as current_sale
	from orders
	group by category, product_id, datepart(year,order_date)
),
prev_cte as(
	select *,
	LAG(current_sale,1,current_sale) over(partition by category, product_id order by year) as prev_sale
	from agg_data
),
growth_cte as (
	select *,
	(current_sale-prev_sale)/prev_sale as growth
	from prev_cte
	where year = 2020
),
rnk_cte as(
	select *,
	rank() over(partition by category order by growth desc) as rnk
	from growth_cte
)
select *
from rnk_cte
where rnk <= 3;

-------------------------------------------------------------------------------------------------

create table call_start_logs(
	phone_number varchar(10),
	start_time datetime
);
insert into call_start_logs values
('PN1','2022-01-01 10:20:00'),('PN1','2022-01-01 16:25:00'),('PN2','2022-01-01 12:30:00')
,('PN3','2022-01-02 10:00:00'),('PN3','2022-01-02 12:30:00'),('PN3','2022-01-03 09:20:00');
create table call_end_logs(
	phone_number varchar(10),
	end_time datetime
);
insert into call_end_logs values
('PN1','2022-01-01 10:45:00'),('PN1','2022-01-01 17:05:00'),('PN2','2022-01-01 12:55:00')
,('PN3','2022-01-02 10:20:00'),('PN3','2022-01-02 12:50:00'),('PN3','2022-01-03 09:40:00');
-- write a query to get start time and end time of each call from above 2 tables.Also create a column of call duration in minutes. 
-- Please do take into account that
-- there will be multiple calls from one phone number and each entry in start table has a corresponding entry in end table.
with new_start as(
	select *, ROW_NUMBER() over(order by phone_number) as start_row_number
	from call_start_logs
),
new_end as(
	select *, ROW_NUMBER() over(order by phone_number) as end_row_number
	from call_end_logs
),
new_table as(
	select ns.phone_number, ns.start_time,ne.end_time
	from new_start ns
	inner join new_end ne on ns.start_row_number= ne.end_row_number
)
select *, DATEDIFF(MI,start_time,end_time) as call_duration
from new_table