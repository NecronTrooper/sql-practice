-- ============================================
-- Неделя 2: Фильтрация и сортировка
-- База данных: dvdrental (PostgreSQL)
-- ============================================


-- 1. Все фильмы с рейтингом и ценой аренды, сортировка по цене ASC
SELECT title, rating, rental_rate
FROM film
ORDER BY rental_rate ASC;


-- 2. Только дорогие фильмы (> 2.99), от дорогих к дешёвым
SELECT title, rating, rental_rate
FROM film
WHERE rental_rate > 2.99
ORDER BY rental_rate DESC;


-- 3. Все фильмы с рейтингом 'PG', отсортированные по названию
SELECT title, rating, rental_rate
FROM film
WHERE rating = 'PG'
ORDER BY title ASC;


-- 4. Топ-5 самых дорогих фильмов с рейтингом 'R'
SELECT title, rating, rental_rate
FROM film
WHERE rating = 'R'
ORDER BY rental_rate DESC
LIMIT 5;


-- 5. Фильмы с ценой аренды 2.99–4.99 и рейтингом PG или PG-13
--    Используем скобки чтобы OR не ломал логику AND
SELECT title, rating, rental_rate
FROM film
WHERE (rating = 'PG' OR rating = 'PG-13')
  AND rental_rate BETWEEN 2.99 AND 4.99
ORDER BY rental_rate DESC;


-- 6. Фильмы где rental_rate != 2.99 и название начинается на 'A'
SELECT title, rating, rental_rate
FROM film
WHERE rental_rate != 2.99
  AND title LIKE 'A%'
ORDER BY rental_rate ASC;