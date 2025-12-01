/*1. display all customer details who have made more than 5 payments.*/
select *, (
select count(*) from payment p
where p.customer_id = c.customer_id) as total_payments
from customer c
where (
select count(*) from payment p
   where p.customer_id = c.customer_id)>5
order by customer_id, total_payments;

/*2. Find the names of actors who have acted in more than 10 films.*/
select a.actor_id, a.first_name, a.last_name, (
select count(*) from film_actor fa
where fa.actor_id = a.actor_id) as total_films 
from actor a
where (
select count(*) from film_actor fa
where fa.actor_id = a.actor_id) > 10;

/*3. Find the names of customers who never made a payment.*/
select c.customer_id, c.first_name, c.last_name, (
select count(*) from payment p 
where p.customer_id = c.customer_id) as no_of_payments
from customer c
where (select count(*) from payment p 
where p.customer_id = c.customer_id) = 0;

/*4. List all films whose rental rate is higher than the average rental rate of all films.*/
select film_id, title, rental_rate
from film
where rental_rate >(select avg(rental_rate) from film)
order by rental_rate;

/*5. List the titles of films that were never rented.*/
select f.film_id, f.title
from film f
where not exists (
select * from inventory i
join rental r on i.inventory_id = r.inventory_id
where i.film_id = f.film_id)
order by f.film_id;

/*6. Display the customers who rented films in the same month as customer with ID 5.*/
select distinct c.customer_id, c.first_name, c.last_name
from customer c
join rental r on r.customer_id = c.customer_id
where month(rental_date) in (
select month(rental_date) from rental
where customer_id = 5)
order by customer_id;

/*select distinct customer_id 
from rental
where month(rental_date) in (
select distinct month(rental_date) 
from rental
where customer_id = 5);

select customer_id,month(rental_date)
from rental 
where customer_id = 5 and customer_id = 459;*/

/*7. Find all staff members who handled a payment greater than the average payment amount.*/
select s.staff_id, s.first_name, s.last_name
from staff s
where exists(
select * from payment p 
where p.staff_id = s.staff_id 
and p.amount > (select avg(amount) from payment p))
order by staff_id;

/*8. Show the title and rental duration of films whose rental duration is greater than the average.*/
select film_id, title, rental_duration from film
where rental_duration > (select avg(rental_duration) from film)
order by rental_duration;

/*9. Find all customers who have the same address as customer with ID 1.*/
select customer_id, first_name, last_name, address_id
from customer
where address_id = (
select address_id from customer
where customer_id = 1);

/*10. List all payments that are greater than the average of all payments.*/
select payment_id, amount from payment
where amount > (select avg(amount) from payment); 
