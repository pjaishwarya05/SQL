/*1.Get all customers whose first name starts with 'J' and who are active.*/
select * 
from customer
where first_name like 'J%'
and active = 1;

/*2.Find all films where the title contains the word 'ACTION' or the description contains 'WAR'.*/
select *
from film
where title like '%action%' or description like '%war%';

/*3.List all customers whose last name is not 'SMITH' and whose first name ends with 'a'*/
select * 
from customer
where last_name not like '%smith%' and first_name like '%a';

/*4.Get all films where the rental rate is greater than 3.0 and the replacement cost is not null.*/
select film_id, title, rental_rate, replacement_cost
from film
where rental_rate > 3.0 and replacement_cost is not null;

/*5.Count how many customers exist in each store who have active status = 1.*/
select store_id,count(distinct(customer_id)) as no_of_customers
from customer 
where active = '1'
group by store_id;

/*6.Show distinct film ratings available in the film table.*/
select rating
from film
group by rating;

/*7.Find the number of films for each rental duration where the average length is more than 100 minutes*/
select rental_duration, count(film_id) as no_of_films
from film
group by rental_duration 
having avg(length) > '100'
order by rental_duration;

/*8.List payment dates and total amount paid per date, but only include days where more than 100 payments were made.*/
select date(payment_date) as pymnt_date, sum(amount) as total_amnt, count(payment_id) as total_pymnts
from payment
group by date(payment_date)
having Count(payment_id)>100;

/*9.Find customers whose email address is null or ends with '.org'*/
select *
from customer
where email is null or email like '%.org';

/*10.List all films with rating 'PG' or 'G', and order them by rental rate in descending order*/
select title, rating, rental_rate
from film
where rating = 'PG' or rating = 'G'
order by rental_rate desc, rating;

/*11.Count how many films exist for each length where the film title starts with 'T' and the count is more than 5.*/
select count(film_id) as no_of_films, length
from film
where title like 'T%'
group by length
having count(film_id)>5
order by length;

SELECT title, length, COUNT(*) AS film_count
FROM film
WHERE title LIKE 'T%'
GROUP BY length
HAVING COUNT(*) > 1;

/*12.List all actors who have appeared in more than 10 films*/
select actor.actor_id, actor.first_name, actor.last_name, count(film_actor.film_id) as no_of_films
from actor, film_actor
where actor.actor_id = film_actor.actor_id
group by actor.actor_id, actor.first_name, actor.last_name
having count(film_actor.film_id) >10
order by count(film_actor.film_id) desc, actor_id;


/*13.Find the top 5 films with the highest rental rates and longest lengths combined, 
ordering by rental rate first and length second.*/
select title, rental_rate, length
from film
order by rental_rate desc, length desc
limit 5;

select max(rental_rate), max(length)
from film;

/*14.Show all customers along with the total number of rentals they have made, ordered from most to least rentals.*/
select customer.customer_id, customer.first_name, customer.last_name,count(rental.rental_id) as no_of_rentals
from customer, rental
where customer.customer_id = rental.customer_id
group by customer.customer_id, customer.first_name, customer.last_name
order by count(rental.rental_id) desc;

/*15.List the film titles that have never been rented*/
select film.title, rental.rental_date
from film, rental, inventory
where film.film_id = inventory.film_id and rental.inventory_id = inventory.inventory_id and rental_date is null;


/*16.Find all staff members along with the total payments they have processed, ordered by total payment amount in descending order.*/
select staff.staff_id, staff.first_name, staff.last_name, sum(payment.amount) as total_payments
from staff, payment
where staff.staff_id = payment.staff_id
group by staff.staff_id, staff.first_name, staff.last_name
order by sum(payment.amount) desc;

/*17.Show the category name along with the total number of films in each category.*/
select category.name as category_name, count(film.film_id) as total_no_of_films
from category, film_category, film
where category.category_id = film_category.category_id and film.film_id = film_category.film_id
group by category.name;

/*18.List the top 3 customers who have spent the most money in total.*/
select customer.customer_id, customer.first_name, customer.last_name, sum(payment.amount) as total_money_spent
from customer, payment
where customer.customer_id = payment.customer_id
group by customer.customer_id, customer.first_name, customer.last_name
order by sum(payment.amount) desc
limit 3;

/*19.Find all films that were rented in the month of May (any year) and have a rental duration greater than 5 days.*/
select film.film_id, film.title, rental.rental_date, film.rental_duration
from film, rental, inventory
where film.film_id = inventory.film_id and rental.inventory_id = inventory.inventory_id and month(rental_date) = 5
having film.rental_duration > 5
order by rental_duration;

/*20.Get the average rental rate for each film category, but only include categories with more than 50 films.*/
select category.name,  category.category_id, avg(film.rental_rate) as avg_rental_rate, count(film_category.film_id) as no_of_films
from category, film, film_category
where film.film_id = film_category.film_id and category.category_id = film_category.category_id
group by category.name, category.category_id
having count(film_category.film_id)>50;











