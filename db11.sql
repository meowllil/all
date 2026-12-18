--1
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(255),
    author_name VARCHAR(255),
    publisher_id INT,
    publisher_name VARCHAR(255),    -- Название издательства
    publisher_city VARCHAR(100)     -- Город, в котором находится издательство
);
--book_id -> title
--book_id -> author_name
--book_id -> publisher_id

--publisher_id -> publisher_name
--publisher_id -> publisher_city

--book_id → publisher_id -> publisher_name
--                       -> publisher_city
CREATE TABLE Publishers (
    publisher_id INT PRIMARY KEY,
    publisher_name VARCHAR(255),
    publisher_city VARCHAR(100)
);

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(255),
    author_name VARCHAR(255),
    publisher_id INT,

    FOREIGN KEY (publisher_id)
        REFERENCES Publishers(publisher_id)
);

--2
--(race_id, driver_id) -> car_model
--(race_id, driver_id) -> finish_time
--car_model -> car_manufacturer

--(race_id, driver_id) → car_model -> car_manufacturer

CREATE TABLE CarModels (
    car_model VARCHAR(100) PRIMARY KEY,
    car_manufacturer VARCHAR(100)
);

CREATE TABLE RaceResults (
    race_id INT,
    driver_id INT,
    car_model VARCHAR(100),
    finish_time TIME,

    PRIMARY KEY (race_id, driver_id),

    FOREIGN KEY (car_model)
        REFERENCES CarModels(car_model)
);

--3
--левая часть зависимости не является суперключом, тк один и тот же тип мероприятия может встречаться в разные дни и в разное время
CREATE TABLE EventTypes (
    event_type VARCHAR(50) PRIMARY KEY,
    room_name VARCHAR(100) NOT NULL
);

CREATE TABLE RoomBookings (
    booking_time TIMESTAMP,
    event_name VARCHAR(255),
    event_type VARCHAR(50),

    PRIMARY KEY (booking_time, event_name),

    FOREIGN KEY (event_type)
        REFERENCES EventTypes(event_type)
);