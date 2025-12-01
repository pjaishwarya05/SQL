/*Stored Procedures
--User gives an input, you can't hardcode every user input(imagine inputs in millions where people use an app
CTEs, Tmp tables or views cant do this, thus stored procedures were introduced
'A Stored Procedure is a saved block of SQL code that can perform complex operations and can be reused by calling it.'
Encapsulate all(SQ, CTEs, TTs, Views) as a Stored Procedure which works as a fn, ot gets triggered when called, 
performs querying and gives results within seconds
Input parameter --you can pass values into SP
Output parameter -- stores results
TTs, bringng data, storing in TTs, processing data from TTs, moving it into main table, all this can be put into a SP
SPs should be called "CALL SP(name)"*/

#Ex- Get all the actors details (without any parameters)
delimiter $$
create procedure actor_details()
begin
	select actor_id, first_name, last_name
    from actor;
end $$
delimiter ;
call actor_details();
    
#Ex- Get all the actors details who acted in more than 3 films (with input parameter)
delimiter $$
create procedure actors_films(in ip_actor_id int)
begin
	select a.actor_id, a.first_name, a.last_name, count(fa.film_id) as no_of_films
    from actor a
    join film_actor fa on a.actor_id = fa.actor_id
    where a.actor_id = ip_actor_id
    group by a.actor_id, a.first_name, a.last_name
    having count(film_id) >3;
end $$
delimiter ;
call actors_films(10);

#Ex- Find actors who acted in films of a given length range(multiple input parameters)
delimiter $$
create procedure actor_films_length(in ip_max_length int, in ip_min_length int)
begin
	select f.film_id, f.title, a.actor_id, a.first_name, a.last_name, f.length
    from film f
    join film_actor fa on fa.film_id = f.film_id
    join actor a on a.actor_id = fa.actor_id
    where f.length between ip_min_length and ip_max_length
    order by f.length;
end $$
delimiter ; 
call actor_films_length(200, 100);

#Ex- Find films in which an actor(input) has acted in the given category(input)
delimiter $$
create procedure actor_category(in ip_actor_id int, in ip_category varchar(20))
begin
	select f.film_id, f.title, a.actor_id, c.name as category_name
    from film f
    join film_category fc on fc.film_id = f.film_id
    join category c on c.category_id = fc.category_id
    join film_actor fa on fa.film_id = f.film_id
    join actor a on a.actor_id = fa.actor_id
    where a.actor_id = ip_actor_id and c.name = ip_category;
end $$
delimiter ;
call actor_category(1, 'Comedy');

#Ex- Get all films rented between two given dates(multiple input parameters)
delimiter $$
create procedure film_rental(in ip_rental_date date, in ip_return_date date)
begin
	select f.film_id, f.title, r.return_date, r.rental_date, datediff(r.return_date, r.rental_date) as rented_days
    from film f
    join inventory i on f.film_id = i.film_id
    join rental r on r.inventory_id = i.inventory_id
    where r.rental_date between ip_rental_date and ip_return_date
    order by datediff(r.return_date, r.rental_date);
end $$
delimiter ;
call film_rental('2005-05-15', '2005-06-30'); 

#Ex- customer_id as input and returns the total number of rentals that customer has made as an output parameter.
delimiter $$
create procedure cust_rental(in ip_customer_id int, out no_of_rentals int)
begin
	select count(*) into no_of_rentals
    from rental
    where customer_id = ip_customer_id;
end $$
delimiter ;
call cust_rental(5, @no_of_rentals);
select @no_of_rentals;

#Ex- Input: city_id → Output: number of customers in that city
delimiter $$
create procedure cust_city(in ip_city_id int, out count_customers int)
begin
	select count(*) into count_customers
    from customer c
    join address a on a.address_id = c.address_id
    join city c1 on c1.city_id = a.city_id
    where c1.city_id = ip_city_id;
end $$
delimiter ;
call cust_city(42, @count_customers);
select @count_customers;

/*Dynamic SP
Pass a table name or schema name as input (No Static I/Ps)
Uses @sql, prepare, execute, deallocate
@sql = query as a string
@val = if we user wants to pass an input value
prepare stmt = change string to an sql query
execute stmt = runs that query and gives results
deallocate = runs one time and stops running in order to save the memory*/

#Ex- Get data from any table
delimiter $$
create procedure datafrom_table(in table_name varchar(25))
begin
	set @sql = concat('select * from ', table_name);
    prepare stmt from @sql;
    execute stmt;
    deallocate prepare stmt;
end $$
delimiter ;
call datafrom_table('city');
    
#Ex- Get data from a specific given column for a given value in a table.
delimiter $$
create procedure datafromcolumn_value(in col_name varchar(50), in col_value varchar(50))
begin
	set @sql = concat('select * from film where ',col_name, '=?');
    set @val = col_value;
    prepare stmt from @sql;
    execute stmt using @val;
    deallocate prepare stmt;
end $$
delimiter ;
call datafromcolumn_value('rating', 'pg');

/*Keys--
Primary Key - A column that uniquely identifies a table
--- PKs can be natural or surrogate
Foreign Key - A key that refers to the primary key of another table to connect tables.
Natural Key - A real-world primary key that just doesn't exist in a DB, like SSN, Aadhar..
---  All natural keys are PKs, but all PKs are not natural keys.
Surrogate Key - A fake key that works in incremental values &  is used as an artificial identifier but is always stable.
---  All surrogate keys are PKs, but all PKs are not surrogate keys.