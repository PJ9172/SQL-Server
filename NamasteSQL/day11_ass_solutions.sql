-- 1- write a sql to find top 3 products in each category by highest rolling 3 months total sales for Jan 2020.
with total_sales as(
	select category, product_name, year(order_date) year, MONTH(order_date) month, sum(sales) sales
	from orders
	group by category, product_name, year(order_date), MONTH(order_date)
),
rolling_sum as(
	select *,
	sum(sales) over(partition by category, product_name, year, month order by year,month rows between 2 preceding and current row) as roll_sum
	from total_sales
),
rn_sale as (
	select *,
	ROW_NUMBER()over(partition by category order by roll_sum desc) as rn
	from rolling_sum
)
select *
from rn_sale
where rn < 4;

-- 2- write a query to find products for which month over month sales has never declined.
with total_sales as (
	select product_name, year(order_date) y, month(order_date) m, sum(sales) sales
	from orders
	group by product_name, year(order_date), month(order_date)
),
month_over as(
	select *,
	lag(sales,1,0) over(partition by product_name order by y,m) as prev_sales
	from total_sales
)
select distinct product_name from month_over where product_name not in 
(select product_name from month_over where sales < prev_sales group by product_name);


-- 3- write a query to find month wise sales for each category for months 
-- where sales is more than the combined sales of previous 2 months for that category.
with month_sales as (
	select category, year(order_date) y, month(order_date) m, sum(sales) sales
	from orders
	group by category, year(order_date), month(order_date)
),
rolling_sales as (
	select *, sum(sales) over(partition by category order by y,m rows between 2 preceding and 1 preceding) as prev_2_month
	from month_sales
)
select *
from rolling_sales
where sales > prev_2_month;
