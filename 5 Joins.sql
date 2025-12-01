#Joins
#INNER JOIN -- returns records that are present in both the tables.
#List customer names and the stores they belong to.
select c.first_name, c.last_name, s.store_id
from customer c
inner join store s on c.store_id = s.store_id;
#List each actor and the films they acted in. Exclude actors who have acted in zero films.
select a.actor_id, a.first_name, a.last_name, f.film_id, f.title
from actor a
inner join film_actor fa on a.actor_id = fa.actor_id
inner join film f on fa.film_id = f.film_id
order by a.actor_id, f.film_id;

#LEFT JOIN -- returns all records from left table and matches from right table, returns null if no record exists in right.
#List all films along with the number of inventory copies they have in stores. 
#Films that have zero copies in any store should show NULL for inventory_id.
select f.film_id, f.title, count(i.inventory_id) as no_of_copies
from film f
left join inventory i on f.film_id = i.film_id
group by f.film_id, f.title
order by count(i.inventory_id);
#Show all films and their rental details, even if the film was never rented
select f.title, count(r.rental_id) as no_of_times_rented
from film f
left join inventory i on i.film_id = f.film_id
left join rental r on r.inventory_id = i.inventory_id
group by f.title
order by count(r.rental_id);

#RIGHT JOIN- returns all records from right table and matches from left table, returns null if no record exists in left.
#List all stores and their staff, even if some stores have no staff assigned
select s.store_id, s1.staff_id
from store s
right join staff s1 on s1.store_id = s.store_id;
#List all languages and any films made in that language. Show languages that have zero films too.
select l.language_id, l.name as language_name, f.film_id, f.title
from film f
right join language l on f.language_id = l.language_id
order by f.film_id;

#FULL OUTER JOIN - matches all records from two tables including nulls (left join -union -right join).
#MySQL doesnt directly allow full outer join and thus union is used between two joins(left&right).
#List all actors and films, showing pairs where an actor acted in a film, actors with zero films and films with zero actors.
select a.actor_id, a.first_name, a.last_name, f.film_id, f.title
from actor a
left join film_actor fa on a.actor_id = fa.actor_id
left join film f on f.film_id = fa.film_id
union
select a.actor_id, a.first_name, a.last_name, f.film_id, f.title
from film f 
right join film_actor fa on f.film_id = fa.film_id
right join actor a on a.actor_id = fa.actor_id
order by actor_id;

#CROSS-JOIN - returns cartesian product of all rows from table 1 and table 2(rows(n)1 * rows(n)2)
#Show all combinations of stores and categories.
select s.store_id, s.manager_staff_id,  c.category_id, c.name as category_name
from store s
cross join category c
order by s.store_id, c.category_id;

#Self Join - table joins with itself
#Find pairs of actors who share the same last name. Avoid duplicates (A–B and B–A) and self-pairs.
select a1.actor_id, a1.first_name, a1.last_name as same_ln, a2.actor_id as a2_id, a2.first_name
from actor a1
join actor a2 on a1.last_name = a2.last_name
and a1.actor_id < a2.actor_id
order by same_ln, a1.actor_id, a2_id;
