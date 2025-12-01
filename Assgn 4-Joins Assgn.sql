#1. List all customers along with the films they have rented.
select c.customer_id, c.first_name, c.last_name, f.film_id, f.title
from customer c
join rental r on r.customer_id = c.customer_id
join inventory i on i.inventory_id = r.inventory_id
join film f on f.film_id = i.film_id
order by c.customer_id, f.film_id;

#2. List all customers and show their rental count, including those who haven't rented any films.
select c.customer_id, c.first_name, c.last_name, count(r.rental_id) as rental_count
from customer c
left join rental r on r.customer_id = c.customer_id
group by c.customer_id, c.first_name, c.last_name
order  by c.customer_id;

#3. Show all films along with their category. Include films that don't have a category assigned.
select f.film_id, f.title, c.category_id, c.name as category_name
from film f
left join film_category fc on fc.film_id = f.film_id
left join category c on c.category_id = fc.category_id
order by f.film_id;

/*4. Show all customers and staff emails from both customer and staff tables using a full outer join
 (simulate using LEFT + RIGHT + UNION).*/
select c.customer_id, c.first_name, c.last_name, c.email, s.staff_id, s.first_name as staff_first_name,
s.last_name as staff_last_name, s.email as staff_email
from customer c
left join staff s on c.email = s.email
union
select c.customer_id, c.first_name, c.last_name, c.email, s.staff_id, s.first_name as staff_first_name,
s.last_name as staff_last_name, s.email as staff_email
from customer c 
right join staff s on c.email = s.email;

#5. Find all actors who acted in the film "ACADEMY DINOSAUR".
select a.actor_id, a.first_name, a.last_name
from actor a 
join film_actor fa on fa.actor_id = a.actor_id
join film f on f.film_id = fa.film_id
where upper(title) = 'ACADEMY DINOSAUR'
order by actor_id;

#6. List all stores and the total number of staff members working in each store, even if a store has no staff.
select st.store_id, count(s.staff_id) as total_staff
from store st
left join staff s on s.store_id = st.store_id
group by st.store_id
order by st.store_id;

#7. List the customers who have rented films more than 5 times. Include their name and total rental count.
select c.customer_id, c.first_name, c.last_name, count(rental_id) as total_rental_count
from customer c
join rental r on r.customer_id = c.customer_id
group by c.customer_id, c.first_name, c.last_name
having count(rental_id) > 5
order by c.customer_id;