#select: retrieves data from table
select * from language;

#select distinct: only unique values, no duplicates are retrieved
select distinct(rating) from film;

#Null or not null
select film_id, rating from film
where rating is null;

select film_id, rental_duration from film
where rental_duration is not null
limit 10;

#count(): counts the total no.of rows
select count(*) from film;

#count(distinct()): returns the count of distinct rows
select count(distinct(film_id)) from film;

#limit: to get desired no.of rows/records-- microsoft uses [top] instead of limit
select first_name, last_name 
from actor
limit 5;

#and- both conditions must satisfy
select film_id, title, length, rating
from film
where length<5 and rating is not null;

#or- either conditions can be satisfied
select film_id, title, length, rating
from film
where length<5 or rating is not null;

#group by-- groups rows based on one or more columns for aggregation
select customer_id, sum(amount) as total_amnt
from payment
group by customer_id;

#having -- filters results created by group by statement
select customer_id, sum(amount) as total_amnt
from payment
group by customer_id
having sum(amount) < 100;

#like %--  used with where clause, % being any no.of.chars, '___' exact string/chars
select title from film where title like '%M%';

#not-- where you dont want something in a specific condtn
#order by-- sorting order-- sorts in asc order by default, can write 'order by () desc' for desc order
select first_name, length(first_name)
from actor
group by first_name
order by length(first_name);

#Order of execution: from--join--where--group by--having--select--order by--limit

/*PK-FK
PK: A unique identifier for each record in a table
FK: A identifier from one table that refers to the PK of another table, relating two tables
PK-FK are also known as Parent-Child tables, Referred-Referrencing tables
Ensures the normalization of tables*/
--refer to assgn1 q14 to q20 for pk-fk qusns