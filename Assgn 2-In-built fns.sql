/*1. Identify if there are duplicates in Customer table. Don't use customer id to check the duplicates*/
select first_name, last_name, email, active, count(*) as dup_count 
from customer
group by first_name, last_name, email, active
having count(*) > 1;

/*2. Number of times letter 'a' is repeated in film descriptions*/
select film_id, description,
sum(
(length(description) - length(replace(description, 'A', ''))) + (length(description) - length(replace(description, 'a', '')))
) as no_of_A 
from  film
group by film_id;

select sum(length(description) - length(replace(lower(description), 'a', ''))) as no_of_A
from  film;

select sum(length(description) - length(replace(lower(description),'a',''))) as count_of_a from sakila.film;

/*3. Number of times each vowel is repeated in film descriptions*/
select film_id, description,
sum(
((length(description) - length(replace(description, 'A', ''))) + (length(description) - length(replace(description, 'a', ''))))+
((length(description) - length(replace(description, 'E', ''))) + (length(description) - length(replace(description, 'e', ''))))+
((length(description) - length(replace(description, 'I', ''))) + (length(description) - length(replace(description, 'i', ''))))+
((length(description) - length(replace(description, 'O', ''))) + (length(description) - length(replace(description, 'o', ''))))+
((length(description) - length(replace(description, 'U', ''))) + (length(description) - length(replace(description, 'u', ''))))
) as no_of_vowels from  film
group by film_id;

select (
sum(length(description) - length(replace(lower(description), 'a', ''))) +
sum(length(description) - length(replace(lower(description), 'e', ''))) +
sum(length(description) - length(replace(lower(description), 'i', ''))) +
sum(length(description) - length(replace(lower(description), 'o', ''))) +
sum(length(description) - length(replace(lower(description), 'u', '')))) as no_of_vowels from  film;

/*4. Display the payments made by each customer  1. Month wise  2. Year wise   3. Week wise*/
select customer_id, sum(amount) as total_amnt, month(payment_date) as month, year(payment_date) as year,
week(payment_date) as week from payment
group by customer_id, month(payment_date), year(payment_date), week(payment_date)
order by customer_id, month(payment_date), year(payment_date), week(payment_date);

select customer_id, sum(amount) as total_amnt, month(payment_date) as month from payment
group by customer_id, month(payment_date);
select customer_id, sum(amount) as total_amnt, year(payment_date) as year from payment
group by customer_id, year(payment_date);
select customer_id, sum(amount) as total_amnt, week(payment_date) as week from payment
group by customer_id, week(payment_date);

/*5. Check if any given year is a leap year or not. You need not consider any table from sakila database.
 Write within the select query with hardcoded date.*/
 select '1800-11-19' as date, year('1800-11-19') as year,
 case
 when year('1800-11-19')%4 = 0 and year('1800-11-19')%100 != 0 or year( '1800-11-19')%400 = 0  then 'Is a leap year'
 else  'Not a leap year'
 end as year_type;
 
/*6. Display number of days remaining in the current year from today*/
select datediff('2025-12-31', curdate()) as remaining_days;

/*7. Display quarter number(Q1,Q2,Q3,Q4) for the payment dates from payment table.*/
select date(payment_date), concat('Q',quarter(payment_date)) as Q_no from payment
order by year(payment_date), quarter(payment_date);

/*8. Display the age in year, months, days based on your date of birth. 
   For example: 21 years, 4 months, 12 days*/

