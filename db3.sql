DROP TABLE IF EXISTS Reader CASCADE;
DROP TABLE IF EXISTS Book CASCADE;
DROP TABLE IF EXISTS Author CASCADE;
DROP TABLE IF EXISTS Authorship CASCADE;
DROP TABLE IF EXISTS Loan CASCADE;

create table Reader (
    id_reader serial primary key,
    full_name varchar(1000) not null,
    phone varchar(20) not null unique
);
 
create table Book (
    isbn_book varchar(20) primary key,
    name_book varchar(1000) not null,
    year_publication int not null check (year_publication between 1000 and 9999)
);
 
create table Author (
    id_author serial primary key,
    full_name_author varchar(1000) not null
);
 
create table Authorship (
    isbn_book varchar(20) not null,
    id_author int not null, 
    primary key (isbn_book, id_author),
    foreign key (isbn_book) references Book(isbn_book) on delete cascade,
    foreign key (id_author) references Author(id_author) on delete restrict
); 
 
create table Loan (
    id_issuance serial primary key,
    id_reader int not null,
    isbn_book varchar(20) not null,
    date_issuance date not null default current_date,
    planed_date_return date not null,
    actual_date_return date,
 
    foreign key (id_reader) references Reader(id_reader) on delete cascade,
    foreign key (isbn_book) references Book(isbn_book) on delete cascade,
 
    check (actual_date_return is null or actual_date_return >= date_issuance),
    check (planed_date_return >= date_issuance)
);

--3.1
INSERT INTO Reader (full_name, phone) VALUES
    ('Анна Петрова', '+7-900-111-22-33'),
    ('Иван Соколов', '+7-900-222-33-44'),
    ('Мария Ким', '+7-900-333-44-55'),
    ('Олег Васильев', '+7-900-444-55-66');

--3.2
INSERT INTO Author (full_name_author) VALUES
    ('Михаил Булгаков'),
    ('Федор Достоевский'),
    ('Лев Толстой'),
    ('Илья Ильф'),
    ('Евгений Петров'),
    ('Аркадий Стругацкий'),
    ('Борис Стругацкий');

INSERT INTO Book (isbn_book, name_book, year_publication) VALUES
    ('978-5-17-118366-8', 'Мастер и Маргарита', 1967),
    ('978-5-389-06256-6', 'Преступление и наказание', 1866),
    ('978-5-04-116716-3', 'Война и мир', 1869),
    ('978-5-699-12014-7', 'Золотой теленок', 1931),
    ('978-5-389-03713-7', 'Пикник на обочине', 1972);

--3.3
INSERT INTO Authorship (isbn_book, id_author) VALUES
    ('978-5-17-118366-8', 1),
    ('978-5-389-06256-6', 2),
    ('978-5-04-116716-3', 3),
    ('978-5-699-12014-7', 4),
    ('978-5-699-12014-7', 5),
    ('978-5-389-03713-7', 6),
    ('978-5-389-03713-7', 7);

--3.4
INSERT INTO Loan (id_reader, isbn_book, date_issuance, planed_date_return, actual_date_return) VALUES
    -- Активные выдачи
    (1, '978-5-17-118366-8', '2026-01-10', '2026-02-10', NULL),
    (2, '978-5-389-06256-6', '2026-01-15', '2026-02-15', NULL),
    (2, '978-5-17-118366-8', '2026-01-20', '2026-02-20', NULL),
    -- Заверешенные выдачи
    (1, '978-5-04-116716-3', '2024-11-01', '2024-12-01', '2024-11-28'),
    (3, '978-5-699-12014-7', '2024-10-05', '2024-11-05', '2024-11-02'),
    (4, '978-5-389-03713-7', '2024-12-20', '2025-01-20', '2025-01-18');

--4.1
UPDATE Reader
SET phone = '+7-900-111-99-00'
WHERE id_reader = 1;

--4.2
UPDATE Loan
SET actual_date_return = CURRENT_DATE
WHERE id_issuance = 1
  AND actual_date_return IS NULL;

  --4.3ъ
INSERT INTO Reader (full_name, phone)
VALUES ('Тестовый Читатель', '+7-900-000-00-00');
DELETE FROM Reader
WHERE phone = '+7-900-000-00-00';
