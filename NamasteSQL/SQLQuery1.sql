
drop table orders;
create table orders(
order_id int primary key,
product_name varchar(20) not null,
amount float check (amount>=0.00),
payment_method varchar(20) default 'cash' check (payment_method='cash' or payment_method='upi')
);

insert into orders values(1, 'shoes', 390.50, 'cash');
insert into orders (order_id, product_name, amount) values (2, 'Bag', 450.90);
insert into orders values(3, 'Belt', 190.50, 'UPI');

select * from orders;

--adding new column
alter table orders add category varchar(20);
insert into orders values(4, 'Belt', 190.50, 'UPI', 'Mens wear');
select * from orders where category = 'Mens wear';

--changing the compatible datatype
alter table orders alter column payment_method varchar(5);

--droping the column 
alter table orders drop column category;
select * from orders;

--update data
update orders
set payment_method = 'UPI'
where order_id = 1;
select * from orders;

--delete record
delete from orders where order_id = 4;