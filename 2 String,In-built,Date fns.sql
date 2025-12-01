select first_name from sakila.actor;
select lpad(first_name, 10, '#') as left_padding from actor;  /*adding extra characters to your string*/
select lpad(film_id, 3, '^') from film_text;

select rpad(last_name, 10, '#') as right_padding from actor
where last_name like '%A%'
limit 10;

select substr(first_name, 1,5) as part_fn from actor;
 /*if you want to start at specific postn & define no.of characters, substring is used*/
select left(first_name, 2) as lfn from actor;  /*starts counting characters from first to desired no.of positions--thus left*/
select right(last_name, 4) as rln from actor;  /*starts counting characters from last(right most) to 4 positions*/

select first_name, last_name, actor_id, concat(first_name,'_',last_name,'_',actor_id) as full_name
from actor; 			/*joins two or more columns with a given character in btw*/

select first_name, reverse(first_name) as reverse_fn from actor limit 20; /*Reverses the characters*/

select first_name, actor_id, concat(first_name,'_',actor_id), reverse(concat(first_name,'_',actor_id)) from actor;  

select last_name, length(last_name) as lngth 
from actor							/*Counts the no.of characters in a given string*/
order by length(last_name);

/*Locate fn is used to locate a specific character from a string in a column*/
select email, locate('@',email) as loctn from customer; /*Trying to find the position at which @ is present in email*/
select first_name, locate('E', first_name,5) as finding_E from actor; 

/*Combination of substr & length*/
select email, substr(email,locate('@',email)+1) as domain from customer;
select first_name, left(first_name, locate('O',first_name)) as idky from actor
where locate('O',first_name) >0;

select * from rental;
select rental_date, substr(rental_date, locate('2005',rental_date)-5) as date from rental;

select email, substring_index(email,locate('@',email)-1) as domain
from customer;  /*Error -- cuz locate gives position no. while substr_index needs a delimeter to extract the substring*/

select email, substring_index(email, '@', 1) as name, substring_index(email,'@',-1) as domain
from customer;       /*substr_index needs you to provide a delimeter to fn*/

select first_name, substring_index(first_name, 'E', 1) from actor;  /*delimeters can be anything but they are case-sensitive*/

select first_name, lower(first_name) from actor;  /*Turns UPPERCASE into lowercase*/
select address, upper(address) from address;   /*Turns lowercase into UPPERCASE*/
/*So, if upper+lower cases are needed, concat & substr fns can be used*/
select first_name, concat(upper(substring(first_name,1,4)),'',lower(substring(first_name,5,8))) as name from actor;

/*Everything inside columns are case-sensitive when you write them in functions*/
select first_name, replace(first_name,'E','#') from actor;

/*Can be used to get results depending on various conditions*/
select actor_id,
case 
when actor_id between '1' and '50' then 'top50'
when actor_id between '51' and '100' then 'middlerange'
else 'other'
end as ranking
from actor 
order by actor_id;

select actor_id, cast(actor_id as decimal(5,3)) from actor;  /*Convert from one data type to another*/

select first_name, concat('###',first_name,'###') as dup_fn, 
trim(both '#' from concat('###',first_name,'###')) as org_fn, 
trim(leading '#' from concat('###',first_name,'###')) as org_fn1,
trim(trailing '#' from concat('###',first_name,'###')) as org_fn2
from actor;  /*rtrim/ltrim fns only work for spaces, to trim any other characters, leading/trailing should be used*/

/*Locate(substr, str, start position) to find the loctn of the req char(refer line 26) while instr(str, substr) cant specificy start postn,
also apparently not case- sensitive*/
select title, locate('Y', title, 6) as find_y from film where locate( 'Y', title, 6)>0;
select title, instr(title, 'Y') as find_y from film where instr(title, 'y')>0;

select concat(title, '_', film_id, '_', rating) as film_details 
from film; /*concat_ws used to join values without mentioning the joining char multiple times*/
select concat_ws('_', title, film_id, rating) as film_details from film;

select name, insert(name, 3,4,'$') as guess_lang 
from language; /*insert fn replaces the specified char from specified starting postn until given no.of positions*/

select concat_ws(space(3), customer_id, last_name, active) 
from customer;   /*Space() adds empty spaces, can be used for formatting or alignment*/

select name, insert(name, 1,0,'$') as $lang 
from language;  /*if the no.of positions are '0', then it just adds the char instead of replacing*/

select amount, format(amount, 1) from payment; /*Format fn shows no.of int after decimal point, here 1-so rounds up*/
select amount, format(amount, 2) from payment; /*Here 2 is given, thus 2 values after decimal pt are shown*/
select amount, format(amount, 3) from payment; /*It adds extra zero since 3 is given in the query, so 3 digits after decimal pt*/

/*REGEXP = Regular expression - looks for records with specified chars*/
select district from address
where district regexp '[bc]';  /*Any record with these chars anywhere in the value*/
select district, right(district,2) from address
where district regexp '[bc]$'; /*$ at the end looks only for values ending with specfd chars*/

select film_id, length, pow(length, 2) as length_sqr from film;

#ceil does rounds up the decimal while floor rounds down the decimal
select amount, ceil(amount), floor(amount)
from payment
limit 10;

##Date Functions
#gives day of the whole date and timestamp
select rental_date, date(rental_date) from rental; 

#gives day, day no(sun as 1, thu as 5) and name of the day of the whole date and time part
select rental_date, day(rental_date), dayofweek(rental_date), dayname(rental_date) from rental; 

#gives month no(jan as 1, feb as 2), month name of the whole date and time part
select rental_date, month(rental_date), monthname(rental_date) from rental;

select rental_date, year(rental_date) from rental; #year
select now(); #gives date and timestamp
select curdate(), curtime(); #curdate() only date, curtime() only time

select rental_date, return_date, datediff(return_date,rental_date) as diff
from rental; #difference between two dates

#Rented for more than 7days
select date(rental_date), date(return_date), datediff(return_date,rental_date) as rented_days from rental
where datediff(return_date,rental_date) > 7
order by datediff(return_date,rental_date) desc;

select max(datediff(return_date,rental_date)) from rental;

select curdate(), date(now()-interval 2 day) as daybfrystrday; #interval n day can be used instead of exact day


/*## Sakila Database SQL Function Practice Questions */
/*1. Show first_name and mask it by replacing all characters except the first one with * using REPEAT().*/
select first_name, concat(left(first_name,1), repeat('*',length(first_name)-1)) as masked_first_name from actor;

/*2. Create a column showing a line separator (30 hyphens) for each actor.*/
select actor_id, first_name, last_name, repeat('-',30) as seperator 
from actor;

/*3. Display film titles with a repeated exclamation mark equal to their rating length (e.g., PG-13 → 5 characters).*/
select film_id, title, rating, repeat('!', length(rating)) as exclaimations, 
concat(title,repeat('!', length(rating))) as title_with_exclaimations
from film;

/*4. Show each actor’s full name using a space as a separator.*/
select first_name, last_name, concat(first_name, ' ', last_name) as full_name
from actor;

/*5. Show a customer’s full address (address, address2, district) using , as a separator (ignoring NULL address2).*/
select c.customer_id, concat_ws(',', address, address2, district)
from customer c
join address a on a.address_id = c.address_id;

/*6. Build an email-like string for each actor in the format: first_name.last_name@sakila.com*/
select first_name, last_name, lower(concat(first_name,'.',last_name,'@sakila.com')) as email
from actor;

/*7. Display first_name and last_name separated by **10 spaces.*/
select first_name, last_name, concat(first_name, repeat(' ',10), last_name) as full_name
from actor;

/*8. Insert the text -LANG- after the 2nd character of each language name.*/
select name, insert(name, 3,0, '-LANG-') as lang
from language;

/*9. Remove the last 3 letters of each film title and replace them with !!!.*/
select film_id, title, concat(left(title, length(title) -3), '!!!') as edited_title
from film;

/*10. Show payment amounts formatted to 2 decimal places.*/
select amount, cast(amount as decimal(5,2)) as decimal_amnt1, cast(amount as decimal(5,1)) as decimal_amnt2
from payment;

/*11. Show total amount paid by each customer formatted with commas (e.g., 1,250.75).*/
select customer_id, format(sum(amount),2) as total_amnt
from payment
group by customer_id;

/*12. Show the average rental rate per category formatted to one decimal place.*/
select c.name as category_name, format(avg(rental_rate),1) as avg_rental_rate
from film f
join film_category fc
on fc.film_id = f.film_id
join category c
on c.category_id = fc.category_id
group by c.category_id, c.name;

/*13. Show first_name and the ASCII value of its first character.*/
select first_name, left(first_name,1) as first_char, ascii(left(first_name,1)) as ASCIIvalue
from actor;

/*14. Return only actors whose first_name **starts with an uppercase letter* (ASCII between 65 and 90).*/
select first_name, ascii(left(first_name,1)) as ASCIIvalue
from actor
where 65 < ascii(left(first_name,1)) < 90
order by ascii(left(first_name,1));

/*15. Display film titles where the first character’s ASCII value is greater than 100.*/
select film_id, title, ascii(left(title,1)) as first_char
from film
where ascii(left(title,1))>100;

/*16. Create a username for each actor: first 3 letters of first_name + actor_id.*/
select actor_id, first_name, concat(left(first_name,3),'',actor_id)
from actor;

/*17. Return actors where first_name contains 'an' using LOCATE > 0.*/
select actor_id, first_name, locate('an',first_name) as an_frstname
from actor
where locate('an',first_name)>0;

/*18. Extract everything after the first underscore in staff.username using SUBSTRING + LOCATE.*/
select username, substring_index(username,'_',1) as after_underscore
from staff;
select username, substring(username,locate('_',username)+1) as after_underscore
from staff;

/*19. Categorize films as **Short, **Medium, **Long* based on length.*/
select film_id, length,
case
when length between '1' and '60' then 'Short'
when length between '61' and '180' then 'Medium'
else 'Long'
end as movie_length_type
from film;

/*20. Convert payment amounts to CHAR and concatenate with currency symbol.*/
select payment_id, amount, concat(cast(amount as char(5)),'$') as total_amnt
from payment;

/*21. Cast film length into DECIMAL(5,2).*/
select film_id, length, cast(length as decimal(5,2)) as len_dec
from film;

/*22. Cast rental duration to CHAR and append “ days”.*/
select rental_duration, concat(cast(rental_duration as char(10)),'days') as duration_days
from film;