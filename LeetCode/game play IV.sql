Create table Activity (player_id int, device_id int, event_date date, games_played int);
Truncate table Activity
insert into Activity (player_id, device_id, event_date, games_played) values ('1', '2', '2016-03-01', '5')
insert into Activity (player_id, device_id, event_date, games_played) values ('1', '2', '2016-03-02', '6')
insert into Activity (player_id, device_id, event_date, games_played) values ('2', '3', '2017-06-25', '1')
insert into Activity (player_id, device_id, event_date, games_played) values ('3', '1', '2016-03-02', '0')
insert into Activity (player_id, device_id, event_date, games_played) values ('3', '4', '2018-07-03', '5')

select * from Activity;

WITH first_login AS (
    SELECT player_id, MIN(event_date) AS first_date
    FROM Activity
    GROUP BY player_id
)
SELECT ROUND(
    CAST(
        (SELECT COUNT(DISTINCT a.player_id)
         FROM Activity a
         JOIN first_login f
         ON a.player_id = f.player_id
         WHERE a.event_date = DATEADD(DAY, 1, f.first_date)
        ) AS FLOAT
    ) / COUNT(DISTINCT player_id), 2
) AS fraction
FROM Activity;
