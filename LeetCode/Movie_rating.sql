Create table  Movies (movie_id int, title varchar(30))
Create table Users (user_id int, name varchar(30))
Create table MovieRating (movie_id int, user_id int, rating int, created_at date)
Truncate table Movies
insert into Movies (movie_id, title) values ('1', 'Avengers')
insert into Movies (movie_id, title) values ('2', 'Frozen 2')
insert into Movies (movie_id, title) values ('3', 'Joker')
Truncate table Users
insert into Users (user_id, name) values ('1', 'Daniel')
insert into Users (user_id, name) values ('2', 'Monica')
insert into Users (user_id, name) values ('3', 'Maria')
insert into Users (user_id, name) values ('4', 'James')
Truncate table MovieRating
insert into MovieRating (movie_id, user_id, rating, created_at) values ('1', '1', '3', '2020-01-12')
insert into MovieRating (movie_id, user_id, rating, created_at) values ('1', '2', '4', '2020-02-11')
insert into MovieRating (movie_id, user_id, rating, created_at) values ('1', '3', '2', '2020-02-12')
insert into MovieRating (movie_id, user_id, rating, created_at) values ('1', '4', '1', '2020-01-01')
insert into MovieRating (movie_id, user_id, rating, created_at) values ('2', '1', '5', '2020-02-17')
insert into MovieRating (movie_id, user_id, rating, created_at) values ('2', '2', '2', '2020-02-01')
insert into MovieRating (movie_id, user_id, rating, created_at) values ('2', '3', '2', '2020-03-01')
insert into MovieRating (movie_id, user_id, rating, created_at) values ('3', '1', '3', '2020-02-22')
insert into MovieRating (movie_id, user_id, rating, created_at) values ('3', '2', '4', '2020-02-25');


(select top 1 name
from Users u, MovieRating m
where u.user_id = m.user_id
group by name
order by count(name) desc, name asc) A

union all

(select top 1 title 
from Movies m, MovieRating mr
where m.movie_id = mr.movie_id and MONTH(created_at) = 2
group by title
order by avg(rating) desc, title asc) B


WITH UserRatings AS (
    SELECT u.name AS results, COUNT(*) AS rating_count
    FROM Users u
    JOIN MovieRating m ON u.user_id = m.user_id
    GROUP BY u.name
),
MovieRatings AS (
    SELECT m.title AS results, AVG(mr.rating) AS avg_rating
    FROM Movies m
    JOIN MovieRating mr ON m.movie_id = mr.movie_id
    WHERE YEAR(mr.created_at) = 2020 AND MONTH(mr.created_at) = 2
    GROUP BY m.title
)
SELECT results FROM (
    SELECT TOP 1 results FROM UserRatings ORDER BY rating_count DESC, results ASC
) AS TopUser

UNION ALL

SELECT results FROM (
    SELECT TOP 1 results FROM MovieRatings ORDER BY avg_rating DESC, results ASC
) AS TopMovie;

