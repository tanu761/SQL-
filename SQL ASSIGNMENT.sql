# QUES 1 ANS 
DESCRIBE employees;

--  (QUES.2 ANS )
-- Constraints enforce rules on data in tables to maintain accuracy & consistency.

-- NOT NULL → prevents missing value
-- PRIMARY KEY → ensures uniqueness + not null
-- UNIQUE → avoids duplicates
-- CHECK → enforces conditions (e.g., age >= 18)
-- DEFAULT → auto-assigns values if not provided
-- FOREIGN KEY → ensures referential integrity

-- EXAMPLE 
-- salary DECIMAL(10,2) DEFAULT 30000,
-- age INT CHECK(age >= 18)

-- (QUES. 3 ANS )
-- NOT NULL & Primary Key
-- NOT NULL ensures column cannot have empty values.
-- Primary Key = UNIQUE + NOT NULL.
-- A primary key cannot contain NULL values because it must uniquely identify each row.

-- (QUES 4 ANS )
# ADD 
ALTER TABLE employees
ADD CONSTRAINT chk_age CHECK (age >= 18);
# REMOVE 
ALTER TABLE employees
DROP CONSTRAINT chk_age;

# QUES.5 ANS 
-- IF YOU TRY TO INSERT A INVALID DATA IT THROUGH AN ERROR .. 
INSERT INTO employees (emp_id, emp_name, age, email, salary)
VALUES (1, 'John', 15, 'john@example.com', 25000);
 
 # QUES .6 ANS 
 CREATE TABLE products (

    product_id INT,

    product_name VARCHAR(50),

    price DECIMAL(10, 2))
-- Make product_id a Primary Key
ALTER TABLE products
ADD CONSTRAINT pk_product PRIMARY KEY (product_id);


-- Change price column to have a default value of 50.00
ALTER TABLE products
MODIFY price DECIMAL(10,2) DEFAULT 50.00;
 
 # QUES.7 ANS 
 # BECAUSE TABLE ARE IN ASSIGNMENT YOU CAN SEE THEIR ..
 SELECT s.student_name, c.class_name
FROM students s
INNER JOIN classes c
ON s.class_id = c.class_id;
 
 # QUES.8 ANS 
SELECT o.order_id, c.customer_name, p.product_name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders o ON oi.order_id = o.order_id
LEFT JOIN customers c ON o.customer_id = c.customer_id;

# QUES.9 ANS 
SELECT p.product_name, SUM(oi.quantity * oi.price) AS total_sales
FROM products p
INNER JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name;

# QUES.10 ANS 
SELECT o.order_id, c.customer_name, oi.quantity
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id;

# SQL COMMANDS PORTION ..
# QUES.1 ANS 
-- Primary Key → uniquely identifies each row in a table (e.g., actor_id in actor, film_id in film, customer_id in customer).
-- Foreign Key → refers to a primary key in another table to enforce relationships (e.g., film_id in inventory is a FK to film(film_id), customer_id in rental is a FK to customer(customer_id)).
--  Difference: PK = unique identity in its own table; FK = reference to maintain relationship across tables.

# QUES .2 ANS 
SELECT * FROM actor;

# QUES .3 ANS 
SELECT * FROM customer;

# QUES. 4 ANS 
SELECT DISTINCT country FROM country;

# QUES.5 ANS 
SELECT * FROM customer
WHERE active = 1;

# QUES.6 ANS 
SELECT rental_id FROM rental
WHERE customer_id = 1;

# QUES.7 ANS 
SELECT * FROM film
WHERE rental_duration > 5;

# QUES.8 ANS 
SELECT COUNT(*) AS total_films
FROM film
WHERE replacement_cost > 15 AND replacement_cost < 20;

# QUES 9 ANS 
SELECT COUNT(DISTINCT first_name) AS unique_first_names
FROM actor;

# QUES.10 ANS 
SELECT * FROM customer
LIMIT 10;

# QUES 11 ANS 
SELECT * FROM customer
WHERE first_name LIKE 'B%'
LIMIT 3;

# QUES 12 ANS 
SELECT title
FROM film
WHERE rating = 'G'
LIMIT 5;
 
 # QUES 13 ANS 
 SELECT * FROM customer
WHERE first_name LIKE 'A%';

# QUES 14 ANS 
SELECT * FROM customer
WHERE first_name LIKE '%a';

# QUES 15 ANS 
SELECT city
FROM city
WHERE city LIKE 'A%a'
LIMIT 4;

 # QUES 16 ANS 
 SELECT * FROM customer
WHERE first_name LIKE '%NI%';

# QUES 17 ANS 
SELECT * FROM customer
WHERE first_name LIKE '_r%';

# QUES 18 ANS 
SELECT * FROM customer
WHERE first_name LIKE 'A%' AND LENGTH(first_name) >= 5;

# QUES 19 ANS 
SELECT * FROM customer
WHERE first_name LIKE 'A%o';
 
 # QUES 20 ANS
 SELECT * FROM film
WHERE rating IN ('PG', 'PG-13');

# QUES 21 ANS 
SELECT * FROM film
WHERE length BETWEEN 50 AND 100;
 
# QUES 22 ANS 
SELECT * FROM actor
LIMIT 50;

# QUES 23 ANS 
SELECT DISTINCT film_id
FROM inventory;

# ✅ Functions
-- QUES 1 ANS 
SELECT COUNT(*) AS total_rentals
FROM rental;

# QUES 2 ANS 
SELECT AVG(rental_duration) AS avg_rental_duration
FROM film;

# QUES 3 ANS 
SELECT UPPER(first_name) AS first_name, UPPER(last_name) AS last_name
FROM customer;

# QUES 4 ANS 
SELECT rental_id, MONTH(rental_date) AS rental_month
FROM rental;

# QUES 5 ANS 
SELECT customer_id, COUNT(*) AS rental_count
FROM rental
GROUP BY customer_id;

# QUES 6 ANS 
SELECT staff_id, SUM(amount) AS total_revenue
FROM payment
GROUP BY staff_id

# QUES 7 ANS 
SELECT c.name AS category_name, COUNT(r.rental_id) AS total_rentals
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name;

# QUES 8 ANS 
SELECT l.name AS language_name, AVG(f.rental_rate) AS avg_rental_rate
FROM film f
JOIN language l ON f.language_id = l.language_id
GROUP BY l.name;

# ✅ Joins
# QUES 9 ANS 
SELECT f.title, c.first_name, c.last_name
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN customer c ON r.customer_id = c.customer_id;

# QUES 10 ANS 
SELECT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.title = 'Gone with the Wind';

# QUES 11 ANS 
SELECT c.first_name, c.last_name, SUM(p.amount) AS total_spent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id;

# QUES 12 ANS 
SELECT c.first_name, c.last_name, ci.city, f.title
FROM customer c
JOIN address a ON c.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE ci.city = 'London'
GROUP BY c.customer_id, f.title;

# ✅ Advanced Joins + GROUP BY
# QUES 13 ANS 
SELECT f.title, COUNT(r.rental_id) AS rental_count
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.title
ORDER BY rental_count DESC
LIMIT 5;

# QUES 14 ANS 
SELECT c.customer_id, c.first_name, c.last_name
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN store s ON i.store_id = s.store_id
GROUP BY c.customer_id
HAVING COUNT(DISTINCT s.store_id) = 2;

# ✅ Windows Functions
# QUES 1 ANS 
SELECT c.customer_id, c.first_name, c.last_name,
       SUM(p.amount) AS total_spent,
       RANK() OVER (ORDER BY SUM(p.amount) DESC) AS spending_rank
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id;

# QUES 2 ANS 
SELECT f.title, p.payment_date,
       SUM(p.amount) OVER (PARTITION BY f.film_id ORDER BY p.payment_date) AS cumulative_revenue
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN payment p ON r.rental_id = p.rental_id;

# QUES 3 ANS 
SELECT f.title, f.length,
       AVG(f.rental_duration) OVER (PARTITION BY f.length) AS avg_duration_same_length
FROM film f;

# QUES 4 ANS 
WITH ranked_films AS (
    SELECT c.name AS category_name, f.title,
           COUNT(r.rental_id) AS rental_count,
           RANK() OVER (PARTITION BY c.name ORDER BY COUNT(r.rental_id) DESC) AS rank_in_category
    FROM film f
    JOIN film_category fc ON f.film_id = fc.film_id
    JOIN category c ON fc.category_id = c.category_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY c.name, f.title
)
SELECT *
FROM ranked_films
WHERE rank_in_category <= 3;

# QUES 5 ANS 
WITH customer_rentals AS (
    SELECT customer_id, COUNT(*) AS total_rentals
    FROM rental
    GROUP BY customer_id
)
SELECT customer_id, total_rentals,
       total_rentals - AVG(total_rentals) OVER () AS diff_from_avg
FROM customer_rentals;

# QUES 6 ANS 
WITH monthly_revenue AS (
    SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month,
           SUM(amount) AS total_revenue
    FROM payment
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
)
SELECT month,
       total_revenue,
       SUM(total_revenue) OVER (ORDER BY month) AS cumulative_revenue
FROM monthly_revenue
ORDER BY month;

# QUES 7 ANS 
WITH ranked_customers AS (
    SELECT c.customer_id, c.first_name, c.last_name,
           SUM(p.amount) AS total_spent,
           NTILE(5) OVER (ORDER BY SUM(p.amount) DESC) AS spending_percentile
    FROM customer c
    JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.customer_id
)
SELECT * FROM ranked_customers
WHERE spending_percentile = 1;  -- Top 20%

# QUES 8 ANS 
SELECT c.name AS category_name, f.title,
       COUNT(r.rental_id) AS rental_count,
       SUM(COUNT(r.rental_id)) OVER (PARTITION BY c.name ORDER BY COUNT(r.rental_id) DESC) AS running_total
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY c.name, f.title;

# QUES 9 ANS 
WITH film_rentals AS (
    SELECT f.film_id, f.title, c.name AS category_name,
           COUNT(r.rental_id) AS rental_count
    FROM film f
    JOIN film_category fc ON f.film_id = fc.film_id
    JOIN category c ON fc.category_id = c.category_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY f.film_id, c.name
)
SELECT *
FROM film_rentals fr
WHERE rental_count < (
    SELECT AVG(rental_count)
    FROM film_rentals
    WHERE category_name = fr.category_name
);
# QUES 10 ANS 
SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month,
       SUM(amount) AS revenue
FROM payment
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY revenue DESC
LIMIT 5;

# ✅ Normalization AND CTE 
# QUES 1 ANS 
-- Violation: A table that stores multiple values in one column (e.g., customer table with a column phone_numbers storing "12345, 67890").
-- Fix: Split into atomic values → each phone number should be in a separate row in a related customer_phone table.

# QUES 2 ANS 
-- A table is in 2NF if it is in 1NF and all non-key attributes depend on the whole primary key.
-- Violation Example: A table with composite PK (student_id, subject_id) but an attribute student_name depends only on student_id.
-- Fix: Split into two tables: student(student_id, student_name) and student_subject(student_id, subject_id).

# QUES 3 ANS 
-- A table is in 3NF if it is in 2NF and no transitive dependency exists.
-- Violation Example: Suppose customer(customer_id, city_id, city_name). Here, city_name depends on city_id, not directly on customer_id.
-- Fix: Move city_name into a separate city table.

# QUES 4 ANS 
-- Take rental table with repeated customer_name:
-- Unnormalized: rental(rental_id, customer_id, customer_name, film_id, film_title, rental_date)
-- 1NF: Split customer_name and film_title into separate tables (customer, film).
-- 2NF: Remove partial dependencies if PK is composite.
-- 3NF: Remove transitive dependencies (e.g., store city_name in a separate city table).

# QUES 5 ANS ✅ CTE Queries..
WITH actor_films AS (
    SELECT a.actor_id, a.first_name, a.last_name,
           COUNT(fa.film_id) AS film_count
    FROM actor a
    JOIN film_actor fa ON a.actor_id = fa.actor_id
    GROUP BY a.actor_id
)
SELECT CONCAT(first_name, ' ', last_name) AS actor_name, film_count
FROM actor_films;

# QUES 6 ANS 
WITH film_lang AS (
    SELECT f.title, l.name AS language_name, f.rental_rate
    FROM film f
    JOIN language l ON f.language_id = l.language_id
)
SELECT * FROM film_lang;

# QUES 7 ANS 
WITH customer_revenue AS (
    SELECT c.customer_id, SUM(p.amount) AS total_revenue
    FROM customer c
    JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.customer_id
)
SELECT c.customer_id, c.first_name, c.last_name, total_revenue
FROM customer c
JOIN customer_revenue cr ON c.customer_id = cr.customer_id;

# QUES 8 ANS 
WITH film_ranks AS (
    SELECT film_id, title, rental_duration,
           RANK() OVER (ORDER BY rental_duration DESC) AS duration_rank
    FROM film
)
SELECT * FROM film_ranks;

# QUES 9 ANS 
WITH frequent_customers AS (
    SELECT customer_id, COUNT(*) AS rental_count
    FROM rental
    GROUP BY customer_id
    HAVING COUNT(*) > 2
)
SELECT c.customer_id, c.first_name, c.last_name, fc.rental_count
FROM customer c
JOIN frequent_customers fc ON c.customer_id = fc.customer_id;

# QUES 10 ANS 
WITH monthly_rentals AS (
    SELECT DATE_FORMAT(rental_date, '%Y-%m') AS month,
           COUNT(*) AS total_rentals
    FROM rental
    GROUP BY DATE_FORMAT(rental_date, '%Y-%m')
)
SELECT * FROM monthly_rentals;

# QUES 11 ANS 
WITH actor_pairs AS (
    SELECT fa1.actor_id AS actor1, fa2.actor_id AS actor2, fa1.film_id
    FROM film_actor fa1
    JOIN film_actor fa2 ON fa1.film_id = fa2.film_id
    WHERE fa1.actor_id < fa2.actor_id
)
SELECT a1.first_name AS actor1_first, a1.last_name AS actor1_last,
       a2.first_name AS actor2_first, a2.last_name AS actor2_last,
       ap.film_id
FROM actor_pairs ap
JOIN actor a1 ON ap.actor1 = a1.actor_id
JOIN actor a2 ON ap.actor2 = a2.actor_id;

# QUES 12 ANS 
-- The Sakila/Mavenmovies staff table does not have a reports_to column,
--  so recursion cannot be practically demonstrated. However, here is the correct recursive CTE query if such a column existed.”
-- Recursive CTE example (theory)
WITH RECURSIVE staff_hierarchy AS (
    SELECT staff_id, first_name, last_name, reports_to
    FROM staff
    WHERE reports_to IS NULL   -- start with top manager
    UNION ALL
    SELECT s.staff_id, s.first_name, s.last_name, s.reports_to
    FROM staff s
    JOIN staff_hierarchy sh ON s.reports_to = sh.staff_id
)
SELECT * FROM staff_hierarchy;

# THANK YOU ASSIGNMENT COMPLETED..