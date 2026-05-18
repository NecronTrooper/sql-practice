-- ============================================
-- Неделя 1: Основы SQL
-- База данных: practice (PostgreSQL)
-- ============================================


-- 1. Создание таблицы customers
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email TEXT,
    birth_date DATE,
    is_active BOOL DEFAULT true
);


-- 2. Вставка 5 клиентов (один без email — NULL, один без birth_date)
INSERT INTO customers (first_name, last_name, email, birth_date)
VALUES
    ('Akezhan', 'Kumarov', 'akezhan.kumarov@gmail.com', '2004-08-19'),
    ('Assylmurat', 'Asyl', 'assylmurat@gmail.com', '2003-05-10'),
    ('M', 'Chopa', 'mukan@gmail.com', '2002-11-23'),
    ('Aliya', 'Bekova', NULL, '2001-03-15'),
    ('Daniyar', 'Seitkali', 'daniyar@gmail.com', '2000-07-04');

-- Вставка без birth_date (NULL подставляется автоматически)
INSERT INTO customers (first_name, last_name, email)
VALUES ('Nurshapagat', 'Shapay', 'shapok@gmail.com');


-- 3. Вывод отдельных колонок
SELECT first_name, last_name, email
FROM customers;


-- 4. Уникальные фамилии
SELECT DISTINCT last_name
FROM customers;

-- Уникальные фамилии с именами (DISTINCT ON — только PostgreSQL)
SELECT DISTINCT ON (last_name) last_name, first_name, email
FROM customers
ORDER BY last_name;


-- 5. Создание таблицы orders с внешним ключом на customers
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    amount NUMERIC(10, 2),
    order_date DATE DEFAULT CURRENT_DATE
);

-- Вставка 3 заказов (order_date проставляется автоматически)
INSERT INTO orders (customer_id, amount)
VALUES (1, 3), (2, 4), (3, 5);

-- Вывод всех заказов
SELECT * FROM orders;