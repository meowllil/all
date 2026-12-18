-- Выполните один раз в учебной базе. Для повтора используйте чистую учебную базу.
drop table if exists lecture12_accounts;

CREATE TABLE lecture12_accounts (
    id INT PRIMARY KEY,
    balance DECIMAL(10, 2) NOT NULL
);
INSERT INTO lecture12_accounts (id, balance) VALUES (1, 1000.00), (2, 500.00);

-- Начинаем транзакцию
BEGIN;

-- 1. Снимаем 100.00 со счета 1
UPDATE lecture12_accounts SET balance = balance - 100.00 WHERE id = 1;

-- 2. Добавляем 100.00 на счет 2
UPDATE lecture12_accounts SET balance = balance + 100.00 WHERE id = 2;

-- Если бы здесь произошел сбой, все изменения бы отменились.
-- Но раз все хорошо, фиксируем изменения.
COMMIT;

ALTER TABLE lecture12_accounts ADD CHECK (balance >= 0); -- Добавим правило, что баланс не может быть отрицательным

BEGIN;

-- Попытка снять больше денег, чем есть на счете
UPDATE lecture12_accounts SET balance = balance - 2000.00 WHERE id = 1;

-- Эта операция вызовет ошибку, так как нарушается ограничение CHECK.
-- После ошибки выполните эту команду отдельно:
ROLLBACK;


BEGIN;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    quantity INT NOT NULL CHECK (quantity >= 0) -- Количество на складе
);

CREATE TABLE order_history (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products (product_id),
    quantity_changed INT NOT NULL,
    notes VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products (product_id, name, quantity) VALUES
(1, 'Ноутбук', 20),
(2, 'Смартфон', 50);
COMMIT;

--1
BEGIN;
UPDATE PRODUCTS SET quantity = quantity - 5 WHERE name = 'Ноутбук';
INSERT INTO order_history (product_id, quantity_changed) VALUES (1, -5);
COMMIT;

--2
BEGIN;
INSERT INTO order_history (product_id, quantity_changed) VALUES (2, -100);
UPDATE PRODUCTS SET quantity = quantity - 100 WHERE name = 'Смартфон';
ROLLBACK;
SELECT * FROM products WHERE name = 'Смартфон';
SELECT * FROM order_history;

--3
BEGIN;
UPDATE products SET quantity = quantity - 2 WHERE name = 'Ноутбук';
ROLLBACK;
SELECT * FROM products WHERE name = 'Ноутбук';

--4
--psql -U postgres -d postgres
--SELECT pg_backend_pid();

--1
BEGIN ISOLATION LEVEL READ COMMITTED;

UPDATE products SET quantity = quantity - 10 WHERE product_id = 2;
--2
BEGIN ISOLATION LEVEL READ COMMITTED; 

SELECT * FROM products WHERE product_id = 2;
--1
COMMIT;
--2
SELECT * FROM products WHERE product_id = 2;
COMMIT;