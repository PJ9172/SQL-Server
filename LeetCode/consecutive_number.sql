Create table Logs (id int, num int)
Truncate table Logs
insert into Logs (id, num) values ('1', '1')
insert into Logs (id, num) values ('2', '1')
insert into Logs (id, num) values ('3', '1')
insert into Logs (id, num) values ('4', '2')
insert into Logs (id, num) values ('5', '1')
insert into Logs (id, num) values ('6', '2')
insert into Logs (id, num) values ('7', '2');

with cte as(
SELECT id, num,
lag(num) over (order by id) as before,
lead(num) over (order by id) as after
FROM logs)
select distinct num ConsecutiveNums from cte
WHERE num=before and before =after



/*with next as(
  select *,
  lead(num) over(order by id) as nextnum
  from Logs
),
consecutive_count as(
  select count(1) as con_count
  from next
  where num = nextnum
)
select * from consecutive_count

select num as ConsecutiveNums
from consecutive_count
where con_count >= 2*/