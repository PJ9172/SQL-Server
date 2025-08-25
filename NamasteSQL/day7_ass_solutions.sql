--  1- write a query to produce below output from icc_world_cup table.
--  team_name, no_of_matches_played , no_of_wins , no_of_losses

--  2- write a query to print first name and last name of a customer using orders table(everything after first space can be 
--  considered as last name), first_name,last_name
select customer_name, TRIM(SUBSTRING(customer_name,1,CHARINDEX(' ',customer_name))) as First_name,
TRIM(SUBSTRING(customer_name, CHARINDEX(' ',customer_name)+1, len(customer_name)) ) as Last_name
from orders


--  3- write a query to print customer name and no of occurence of character 'n' in the customer name.
--  customer_name , count_of_occurence_of_n
select customer_name , 
len(customer_name)-len(replace(lower(customer_name),'n','')) as count_of_occurence_of_n
from orders


--  4- the first 2 characters of order_id represents the country of order placed . write a query to print total no of 
--  orders placed in each country (an order can have 2 rows in the data when more than 1 item was purchased in the order 
--  but it should be considered as 1 order)
select left(order_id,2) as Country, count(distinct order_id) as total_orders
from orders
group by left(order_id,2)
