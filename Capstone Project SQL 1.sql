/*capstone project SQL 1
  Group Member  1
  1.Ermias Taye
  2.Eden E. Asfaw
  3.Elias Zemedkun
  4.Yeme Arias
*/
--Section 1: DDL and DML (Scenario-Based)
/*Scenario 
1.A new customer walks into the store to rent a movie. You need to capture all the necessary 
information.*/
create temp table new_customer(customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
               store_id int not null,
			   first_name varchar (50) not null, 
			   last_name varchar (50) not null,
			   email varchar (50), 
			   address_id int not null, 
			   activebool boolean not null, 
			   active int,
			   create_date timestamp 
			   )
/* 
2.Insert a record for the new customer into the new_customer table.*/
insert into new_customer(  store_id, first_name, last_name , 
            email, address_id,activebool, active, create_date)
values (1,'Mark','Peter', 'peter@gmail.com' , 25 , 'true',1, current_timestamp );
select * from new_customer

/*3.Insert the customer into the main customer table based on the record in new_customer.*/
insert into customer (store_id, first_name, last_name , 
                   email, address_id,activebool, active, create_date) 
select  store_id, first_name, last_name , 
        email, address_id,activebool, active, create_date from new_customer;
		
select * from customer  order by last_update desc

/*4.Simulate a new rental:
  Insert a new record into the rental table for this customer, including rental date, 
  inventory_id (assume it’s available), and staff_id.*/

insert into rental (customer_id,rental_date,inventory_id,staff_id) 
            values (600,current_timestamp,4441,2)

select * from rental order by last_update desc

/* 5.Insert a corresponding payment record into the payment
--table for this rental, recording the amount and payment date.*/

insert into payment (payment_id,customer_id,amount,staff_id,rental_id,payment_date) 
             values (1212,600,5,2,16051,current_timestamp) 

  select * from payment order by payment_date desc

/*Section 2: DQL — Data Query Language (SELECT, WHERE, Aggregates, 
  GROUP BY, HAVING, ORDER BY, JOINS, Subqueries)
  General Analysis */

/* 6. Create a temporary table new_film with fields such as title, description,
      release_year, language_id, rental_duration, rental_rate, length, replacement_cost, and rating. */
  create temp table new_film (
    title varchar (255)  not null,
    description text,
    release_year int,
    language_id smallint not null,
    rental_duration smallint not null ,
    rental_rate decimal(4, 2) not null default 4.99,
    length smallint,
    replacement_cost decimal(5, 2) not null default 19.99,
    rating varchar(10) default 'G' )

/* 7. Insert a record for the new film into new_film table. */

INSERT INTO new_film ( title,  description, release_year,  language_id,  
        rental_duration,  rental_rate,  length, replacement_cost, rating ) 
VALUES ('THE LAST HORIZON','A thrilling sci-fi adventure following a crew exploring 
        the outer edges of the solar system.', 2026, 1, 5, 4.99, 132,  24.99, 'PG-13')

  
  
-- 8.List the top 10 longest movies along with their length and title.
   select * from film order by length desc limit 10;

-- 9.Find all customers who have rented more than 10 movies.
   select c.customer_id, c.first_name,c.last_name, count(rental_id) as total_rentals
   from customer c
   inner join rental r on c.customer_id = r.customer_id
   group by c.customer_id,c.first_name, c.last_name
   having count(r.rental_id)>10
   order by total_rentals desc

-- 10.Get the average rental rate for each movie rating (G, PG, R, etc.)
   select rating , round(avg(rental_rate),2) as average_rental_rate
   from film
   group by rating 
   order by average_rental_rate desc

-- 11.Find the top 5 cities with the most customers.
   select ci.city,ci.city_id, count(customer_id) as total_customer
   from customer c
   inner join address a on c.address_id = a.address_id
   inner join city ci on a.city_id = ci.city_id
   group by ci.city_id, ci.city
   order by total_customer desc
   limit 5

-- 12.Show the total revenue (payment amount) collected by each staff member.
   select s.staff_id, s.first_name, s.last_name , sum(amount) as total_revenue from staff s
   inner join payment p on s.staff_id = p.staff_id
   group by s.staff_id, s.first_name, s.last_name 
   order by total_revenue asc

-- 13.Retrieve the 10 most rented films along with how many times each was rented.
   select f.film_id, f.title, count(rental_id) as rental_count
   from film f
   inner join inventory i on f.film_id = i.film_id
   inner join  rental r on i.inventory_id = r.inventory_id
   group by f.film_id, f.title
   order by rental_count desc
   limit 10

-- 14.Find the customer who has spent the most in total payments.
   select c.customer_id, c.first_name, c.last_name , sum(amount) as total_spent
   from customer c
   inner join payment p on c.customer_id = p.customer_id
   group by c.customer_id, c.first_name, c.last_name 
   order by total_spent desc  limit 1

-- 15.List all movies that have never been rented.
   select f.film_id, f.title from film f
   left join inventory i on f.film_id = i.film_id
   left join rental r on i.inventory_id = r.inventory_id
   where r.rental_id is null
   order by f.title asc

JOINs and Subqueries

--16. Show each rental, including customer full name, film title, and rental date.
select concat(c.First_name ,'  ', c.last_name ) as Full_Name ,rental_date , title
        from  customer c 
     inner join rental r on r.customer_id = c.customer_id 
     inner join inventory i ON r.inventory_id = i.inventory_id
     inner join film f ON i.film_id = f.film_id
 group by c.First_name , c.last_name , c.customer_id,  rental_date ,title
 order by rental_date desc;
 
--17. Display the customers who have rented a film categorized as “Comedy”.  

select distinct
       c.Customer_id, concat(c.first_name, '  ' , c.last_name) as full_name , c.email
       from customer c
    inner join rental r on c.customer_id = r.customer_id
	inner join inventory i ON r.inventory_id = i.inventory_id
    inner join film_category fc ON i.film_id = fc.film_id
	inner join category ca on fc.category_id = ca.category_id
where ca.name = 'Comedy'
order by full_name;

--18. Find the names of staff members who processed rentals in 2006.

select concat(s.first_name, '  ' , s.last_name) as staff_name , s.staff_id ,r.rental_date ,
       r.inventory_id, r.customer_id
       from staff s
	 inner join rental r on s.staff_id = r.staff_id
where r.rental_date >= '2006-01-01' AND r.rental_date <= '2006-12-30'
group by staff_name, s.staff_id ,r.rental_date , r.inventory_id, r.customer_id
order by r.inventory_id;

--19. Retrieve all customers who rented a film with a rental rate greater than the average rental rate.

select c.customer_id, c.first_name, c.last_name, c.email
      from customer c
 where exists  ( select 1 from rental r
    inner join inventory i ON r.inventory_id = i.inventory_id
    inner join film f ON i.film_id = f.film_id
    where r.customer_id = c.customer_id
    and f.rental_rate > (select avg(rental_rate) from film) );

--20. List all actors who have appeared in more than 20 films.

  select distinct  a.actor_id, concat(a.first_name, ' ', a.last_name) as actor_name ,count(fa.film_id) 
  from actor a
  inner join film_actor fa on a.actor_id = fa.actor_id
  inner join film f on f.film_id = fa.film_id 
  group by a.actor_id , actor_name 
  having count(fa.film_id) > 20
  order by count desc






  

