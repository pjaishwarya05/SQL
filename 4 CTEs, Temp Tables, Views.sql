/*CTE: Common Table Expression
CTEs reduces the complexity of SQ
CTEs are created at runtime and gives result at main query level insert, select, update or delete statements(disadv)
Format: with [name of CTE] as .... followed by 
Multiple CTEs can be written in a single query
Advantages are reusability and readability & multiple CTEs can be used in a single query
Disadv is scope is at execution of query level*/
#Example: /*1. display all customer details who have made more than 5 payments.*/
#### as a Subquery
select c.customer_id, c.first_name, c.last_name, c.email, c.address_id, c.active, (
select count(*) from payment p
where p.customer_id = c.customer_id) as total_payments
from customer c
where (
select count(*) from payment p
   where p.customer_id = c.customer_id)>5
order by total_payments, customer_id;
#### as a CTE
with customer_payments as (
select c.customer_id, c.first_name, c.last_name, c.email, c.address_id, c.active, count(p.payment_id) AS total_payments
from customer c
left join payment p on c.customer_id = p.customer_id
group by customer_id, c.first_name, c.last_name, c.email, c.address_id, c.active
)
select *
from customer_payments
where total_payments > 5
order by total_payments, customer_id;

/*A recursive CTE is a CTE that repeats itself until a condition is met
--Recursive CTEs will keep repeating something and prints results
---Format: with recursive name as.... -->anchor no(starting row), ---> recursive no(generate next no)*/

/*Temporary Tables
Its a table that exists only until the session is active or until it is dropped
Useful for storing intermediate results or testing transfrmnts without affecting actual data
Doesnt exist physically, only created in memory
Only accessible to your current session, not visible to other users*/
create temporary table temp_customer_payments as
select c.customer_id, c.first_name, c.last_name, c.email, c.address_id, c.active, count(p.payment_id) AS total_payments
from customer c
left join payment p on p.customer_id = c.customer_id
group by customer_id, c.first_name, c.last_name, c.email, c.address_id, c.active;
select * 
from temp_customer_payments
where total_payments > 5
order by total_payments, customer_id;


/*Views
A virtual table created using a stored SQL query
It limits what users can see
At orgnztn level, one can see views created by another user who use the same DB 
It helps with protection of your data, orgnl data inside the view can be hidden by giving aliasing
Abstraction lvl- You show what the user wants, not all the data that is present
Disadv - When views with only select statements are altered, the org data will also be altered, but a view with aggregations,
group by statements or joins cannot be altered easily*/
create view v_customer_payments as
select c.customer_id, c.first_name, c.last_name, c.email, c.address_id, c.active, count(p.payment_id) AS total_payments
from customer c
left join payment p on p.customer_id = c.customer_id
group by customer_id, c.first_name, c.last_name, c.email, c.address_id, c.active;
select * 
from v_customer_payments
where total_payments > 5
order by total_payments, customer_id;