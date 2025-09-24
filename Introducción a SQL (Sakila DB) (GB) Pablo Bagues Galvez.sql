
-- 1 Utilice la base de datos Sakila.
USE sakila;

-- 2 Obtenga todos los datos de las tablas actor, film y customer
SELECT * FROM actor;
SELECT * FROM film;
SELECT * FROM customer;

-- 3 Obtener títulos de películas
SELECT DISTINCT title FROM film;

-- 4 
SELECT DISTINCT name AS language FROM language;

-- 5
-- 5.1
SELECT COUNT(store_id) FROM store;
 
-- 5.2
SELECT COUNT(staff_id) FROM staff;
 
-- 5.3
SELECT first_name, last_name FROM staff;

-- 1.
SELECT * FROM actor
WHERE first_name = "Scarlett";
 
-- 2. 
SELECT * FROM actor
WHERE last_name = "Johansson";
 
-- 3. 
SELECT COUNT(DISTINCT inventory.film_id) FROM inventory
JOIN rental ON inventory.inventory_id = rental.inventory_id;
 
-- 4. 
SELECT COUNT(DISTINCT inventory.film_id) FROM rental
JOIN inventory ON rental.inventory_id = inventory.inventory_id;
 
-- 5.
SELECT MIN(rental_duration) AS min,
       MAX(rental_duration) AS max
FROM film;
 
-- 6.
SELECT MIN(length) AS min,
       MAX(length) AS max
FROM film;
 
-- 7.
SELECT AVG(length) FROM film;
 
-- 8. 
SELECT FLOOR(AVG(length) / 60) AS hours,
    ROUND(AVG(length) % 60) AS minutes
FROM film;
 
-- 9. 
SELECT COUNT(*) FROM film
WHERE length > 180;
 
-- 10. 
SELECT CONCAT(first_name, ' ', UPPER(last_name), " - ", email) FROM customer;
 
-- 11.
SELECT MAX(LENGTH(title)) FROM film;

