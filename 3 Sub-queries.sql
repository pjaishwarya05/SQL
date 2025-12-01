#Subqueries are used for filtering
#Can be used with multiple tables
#Ex- filtering actor_id from actor wrt actor_id from film_actor table
#Can be single row, multiple row,co-related SQ, in select statement, in where statement, exists or not exists
#Can be written as a column in select stmnt/ Ex- select a,b,c, (SQ) from table;
#Co-related SQ is a SQ that refers to col from main query & is executed once for each row in outer query
#Scope of SQ is limited to main level query only
#Main disadv is it takes lot of time to filter out data & gets confused without limits

#Derived Tables: Writing a SQ & calling it as Tables
#In a SQ, you define condtns using where, in and all are used.
#In DT, you directly define your SQ as a table. 
#Ex- select first_name from actor, select first_name from [(--- /----/---)]--DT
#Its a temp table in the DB and its scope wont exist outside of query

#Single row subquery
#Find the staff member who has processed the highest total payment amount.
select s.staff_id, s.first_name, s.last_name,(
select sum(amount) from payment p 
where p.staff_id = s.staff_id) as highest_amnt
from staff s
order by highest_amnt desc
limit 1;

#Multiple row subquery
#List 10 actors who have acted in more than 1 film.
select a.actor_id, a.first_name, a.last_name,
(select count(*) from film_actor fa
where fa.actor_id = a.actor_id) as no_of_films 
from actor a
where (select count(*) from film_actor fa
where fa.actor_id = a.actor_id) >1
limit 10;

#Multiple column subquery
#Find actors whose (first_name, last_name) pair matches someone else in the actors table.
select actor_id,first_name, last_name
from actor
where (first_name, last_name) in(
select first_name, last_name
from actor
group by first_name, last_name
having count(*)>1);

#Co-related SQ
#List films whose rental rate is higher than the average rental rate for their category.
select f.film_id, f.title, f.rental_rate, fc.category_id, c.name as category_name from film f
join film_category fc on fc.film_id = f.film_id
join category c on c.category_id = fc.category_id
where f.rental_rate > ( 
select avg(f1.rental_rate) from film f1
join film_category fc1 on fc1.film_id = f1.film_id
where fc1.category_id = fc.category_id);

#exists/not exists
#List all films for which there exists at least one rental in the year 2006
select f.film_id, f.title from film f
where exists (
select film_id from inventory i
join rental r on i.inventory_id = r.inventory_id
where i.film_id = f.film_id
and year(r.rental_date) = '2006'); 




