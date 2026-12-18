-- Подключитесь к учебной базе, в которой выполнена подготовка к практике 12
BEGIN;

-- Выбираем строку с товаром и СРАЗУ ЖЕ ставим на нее эксклюзивную блокировку.
-- Если другая транзакция уже заблокировала эту строку, наша транзакция будет ждать.
SELECT quantity FROM products WHERE product_id = 1 FOR UPDATE;

-- Допустим, мы прочитали, что quantity = 15.
-- Другие транзакции не смогут изменить строку, пока держится блокировка.
UPDATE products SET quantity = quantity - 5
WHERE product_id = 1 AND quantity >= 5;

COMMIT;


BEGIN;

CREATE TABLE accounts (
    id INT PRIMARY KEY,
    owner_name VARCHAR(255),
    balance DECIMAL(12, 2) NOT NULL CHECK (balance >= 0)
);

INSERT INTO accounts (id, owner_name, balance) VALUES
(1, 'Иван', 1000.00),
(2, 'Мария', 2500.00);
COMMIT;

--1)
--1
BEGIN ISOLATION LEVEL READ COMMITTED;
SELECT * FROM accounts WHERE id = 1 FOR UPDATE;
--2
BEGIN ISOLATION LEVEL READ COMMITTED;
SELECT balance FROM accounts WHERE id = 1;
UPDATE accounts SET balance = balance - 200 WHERE id = 1;
--1
UPDATE accounts SET balance = 1100.00 WHERE id = 1;
COMMIT;
--2
COMMIT;
SELECT balance FROM accounts WHERE id = 1;


--2)
UPDATE accounts SET balance = 1000.00 WHERE id = 1;

UPDATE accounts SET balance = 2500.00 WHERE id = 2;
--1
BEGIN ISOLATION LEVEL READ COMMITTED;
--2
BEGIN ISOLATION LEVEL READ COMMITTED;
--1
UPDATE accounts SET balance = balance - 500 WHERE id = 1;
--2
UPDATE accounts SET balance = balance - 300 WHERE id = 2;
--1
UPDATE accounts SET balance = balance + 500 WHERE id = 2;
--2
UPDATE accounts SET balance = balance + 300 WHERE id = 1;