
DROP TABLE IF EXISTS reviews CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS product_variants CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS fragrance_families CASCADE;
DROP TABLE IF EXISTS brands CASCADE;
DROP TYPE IF EXISTS country_type CASCADE;
DROP TYPE IF EXISTS concentration_type CASCADE;
DROP TYPE IF EXISTS sex_type CASCADE;
DROP TYPE IF EXISTS order_status_type CASCADE;
DROP TYPE IF EXISTS brand_type CASCADE;

CREATE TYPE country_type AS ENUM (
    'France',
    'Italy',
    'Germany',
    'USA',
    'UK',
    'Spain',
    'UAE',
    'Sweden',
    'Japan',
    'Russia',
    'Oman'
);

CREATE TYPE concentration_type AS ENUM (
    'Parfum',
    'EDP',
    'EDT',
    'EDC',
    'Eau Fraiche'
);

CREATE TYPE sex_type AS ENUM (
    'Unisex',
    'Male',
    'Female'
);

CREATE TYPE order_status_type AS ENUM (
    'New',
    'Paid',
    'In_delivery',
    'Completed',
    'Cancelled'
);

CREATE TYPE brand_type AS ENUM (
    'Dior',
    'Chanel',
    'Guerlain',
    'Givenchy',
    'Lancome',
    'Yves Saint Laurent',
    'Jean Paul Gaultier',
    'Mugler',
    'Maison Francis Kurkdjian',
    'Diptyque',
    'Giorgio Armani',
    'Prada',
    'Gucci',
    'Versace',
    'Valentino',
    'Dolce & Gabbana',
    'Tom Ford',
    'Calvin Klein',
    'Carolina Herrera',
    'Ralph Lauren',
    'Burberry',
    'Jo Malone London',
    'Hugo Boss',
    'Byredo',
    'Amouage'
);

CREATE TABLE brands (
    brand_id SERIAL PRIMARY KEY,
    brand_name brand_type NOT NULL UNIQUE,
    country country_type NOT NULL,
    foundation_year INT NOT NULL CHECK (foundation_year > 0)
);

CREATE TABLE fragrance_families (
    family_id SERIAL PRIMARY KEY,
    family_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    brand_id INT NOT NULL,
    family_id INT NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    concentration concentration_type NOT NULL,
    sex sex_type NOT NULL,
    release_year INT CHECK (release_year > 0),

    CONSTRAINT fk_products_brand
        FOREIGN KEY (brand_id)
        REFERENCES brands(brand_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_products_family
        FOREIGN KEY (family_id)
        REFERENCES fragrance_families(family_id)
        ON DELETE RESTRICT
);

CREATE TABLE product_variants (
    variant_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL,
    volume_ml INT NOT NULL CHECK (volume_ml > 0),
    is_tester BOOLEAN NOT NULL DEFAULT FALSE,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    barcode VARCHAR(50) NOT NULL UNIQUE,

    CONSTRAINT fk_variants_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON DELETE CASCADE
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    discount_percent INT NOT NULL DEFAULT 0
        CHECK (discount_percent BETWEEN 0 AND 100)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status order_status_type NOT NULL DEFAULT 'New',

    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE RESTRICT
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    variant_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),

    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_items_variant
        FOREIGN KEY (variant_id)
        REFERENCES product_variants(variant_id)
        ON DELETE RESTRICT
);

CREATE TABLE reviews (
    review_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_text TEXT,
    review_date TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_reviews_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_reviews_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON DELETE CASCADE,

    CONSTRAINT unique_customer_product
        UNIQUE (customer_id, product_id)
);

SELECT * FROM brands
WHERE country::TEXT ILIKE '%france%'
   OR country::TEXT ILIKE '%italy%'
   OR country::TEXT ILIKE '%germany%'
   OR country::TEXT ILIKE '%usa%'
   OR country::TEXT ILIKE '%uk%'
   OR country::TEXT ILIKE '%spain%'
   OR country::TEXT ILIKE '%uae%'
   OR country::TEXT ILIKE '%sweden%'
   OR country::TEXT ILIKE '%japan%'
   OR country::TEXT ILIKE '%russia%'
   OR country::TEXT ILIKE '%oman%';

SELECT * FROM products
WHERE concentration::TEXT ILIKE '%parfum%'
   OR concentration::TEXT ILIKE '%edp%'
   OR concentration::TEXT ILIKE '%edt%'
   OR concentration::TEXT ILIKE '%edc%'
   OR concentration::TEXT ILIKE '%eau fraiche%';

SELECT * FROM products
WHERE sex::TEXT ILIKE '%unisex%'
   OR sex::TEXT ILIKE '%male%'
   OR sex::TEXT ILIKE '%female%';

SELECT * FROM orders
WHERE status::TEXT ILIKE '%new%'
   OR status::TEXT ILIKE '%paid%'
   OR status::TEXT ILIKE '%in_delivery%'
   OR status::TEXT ILIKE '%completed%'
   OR status::TEXT ILIKE '%cancelled%';

SELECT * FROM brands
WHERE brand_name::TEXT ILIKE '%dior%'
   OR brand_name::TEXT ILIKE '%chanel%'
   OR brand_name::TEXT ILIKE '%guerlain%'
   OR brand_name::TEXT ILIKE '%givenchy%'
   OR brand_name::TEXT ILIKE '%yves saint laurent%'
   OR brand_name::TEXT ILIKE '%giorgio armani%'
   OR brand_name::TEXT ILIKE '%prada%'
   OR brand_name::TEXT ILIKE '%gucci%'
   OR brand_name::TEXT ILIKE '%versace%'
   OR brand_name::TEXT ILIKE '%tom ford%'
   OR brand_name::TEXT ILIKE '%calvin klein%'
   OR brand_name::TEXT ILIKE '%burberry%'
   OR brand_name::TEXT ILIKE '%hugo boss%'
   OR brand_name::TEXT ILIKE '%byredo%'
   OR brand_name::TEXT ILIKE '%amouage%';

INSERT INTO brands (brand_name, country, foundation_year)
VALUES
    ('Dior', 'France', 1946),
    ('Chanel', 'France', 1910),
    ('Guerlain', 'France', 1828),
    ('Givenchy', 'France', 1952),
    ('Yves Saint Laurent', 'France', 1961),

    ('Giorgio Armani', 'Italy', 1975),
    ('Prada', 'Italy', 1913),
    ('Gucci', 'Italy', 1921),
    ('Versace', 'Italy', 1978),

    ('Tom Ford', 'USA', 2005),
    ('Calvin Klein', 'USA', 1968),

    ('Burberry', 'UK', 1856),
    ('Hugo Boss', 'Germany', 1924),
    ('Byredo', 'Sweden', 2006),
    ('Amouage', 'Oman', 1983);

INSERT INTO fragrance_families (family_name, description)
VALUES
    ('Floral', 'Цветочные ароматы с нотами розы, жасмина и других цветов.'),

    ('Woody', 'Древесные ароматы с нотами сандала, кедра и ветивера.'),

    ('Oriental', 'Восточные ароматы с пряными, смолистыми и тёплыми нотами.'),

    ('Citrus', 'Цитрусовые ароматы с нотами лимона, бергамота и апельсина.'),

    ('Fruity', 'Фруктовые ароматы с нотами ягод, персика и других фруктов.'),

    ('Gourmand', 'Сладкие ароматы с нотами ванили, карамели и шоколада.'),

    ('Fresh', 'Свежие ароматы с лёгким, прохладным и чистым характером.');

INSERT INTO products
    (brand_id, family_id, product_name, concentration, sex, release_year)
VALUES
    ((SELECT brand_id FROM brands WHERE brand_name = 'Dior'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Woody'),
     'Sauvage', 'EDT', 'Male', 2015),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Dior'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Fresh'),
     'Homme Cologne', 'EDC', 'Male', 2013),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Chanel'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Floral'),
     'Chance Eau Tendre', 'EDT', 'Female', 2010),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Chanel'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Oriental'),
     'Coco Mademoiselle', 'EDP', 'Female', 2001),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Guerlain'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Oriental'),
     'Shalimar', 'EDP', 'Female', 1925),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Guerlain'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Woody'),
     'L''Homme Ideal', 'EDP', 'Male', 2014),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Givenchy'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Woody'),
     'Gentleman', 'EDP', 'Male', 2017),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Givenchy'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Floral'),
     'Irresistible', 'EDP', 'Female', 2020),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Yves Saint Laurent'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Oriental'),
     'Black Opium', 'EDP', 'Female', 2014),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Yves Saint Laurent'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Woody'),
     'Y Eau de Parfum', 'EDP', 'Male', 2018),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Giorgio Armani'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Fresh'),
     'Acqua di Gio', 'EDT', 'Male', 1996),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Giorgio Armani'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Floral'),
     'My Way', 'EDP', 'Female', 2020),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Prada'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Floral'),
     'Paradoxe', 'EDP', 'Female', 2022),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Prada'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Woody'),
     'Luna Rossa Carbon', 'EDT', 'Male', 2017),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Gucci'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Floral'),
     'Bloom', 'EDP', 'Female', 2017),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Gucci'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Fruity'),
     'Flora Gorgeous Gardenia', 'EDP', 'Female', 2021),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Versace'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Fresh'),
     'Dylan Blue', 'EDT', 'Male', 2016),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Versace'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Floral'),
     'Bright Crystal', 'EDT', 'Female', 2006),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Tom Ford'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Woody'),
     'Oud Wood', 'EDP', 'Unisex', 2007),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Tom Ford'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Gourmand'),
     'Lost Cherry', 'EDP', 'Unisex', 2018),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Calvin Klein'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Fresh'),
     'CK One', 'EDT', 'Unisex', 1994),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Calvin Klein'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Fresh'),
     'Euphoria', 'EDP', 'Female', 2005),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Burberry'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Fruity'),
     'Her', 'EDP', 'Female', 2018),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Burberry'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Woody'),
     'London for Men', 'EDT', 'Male', 2006),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Hugo Boss'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Woody'),
     'Boss Bottled', 'EDT', 'Male', 1998),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Hugo Boss'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Fresh'),
     'Hugo Man', 'EDT', 'Male', 1995),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Byredo'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Woody'),
     'Gypsy Water', 'EDP', 'Unisex', 2008),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Byredo'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Floral'),
     'Blanche', 'EDP', 'Unisex', 2009),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Amouage'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Oriental'),
     'Interlude Man', 'EDP', 'Male', 2012),

    ((SELECT brand_id FROM brands WHERE brand_name = 'Amouage'),
     (SELECT family_id FROM fragrance_families WHERE family_name = 'Oriental'),
     'Guidance', 'EDP', 'Female', 2023);

INSERT INTO product_variants
    (product_id, volume_ml, is_tester, price, stock_quantity, barcode)
VALUES
    (1, 3, TRUE, 500, 20, 'PRF-001-03'),
    (1, 8, TRUE, 1200, 15, 'PRF-001-08'),
    (1, 50, FALSE, 6500, 10, 'PRF-001-50'),
    (1, 100, FALSE, 9500, 7, 'PRF-001-100'),

    (2, 3, TRUE, 500, 20, 'PRF-002-03'),
    (2, 8, TRUE, 1200, 15, 'PRF-002-08'),
    (2, 50, FALSE, 6500, 10, 'PRF-002-50'),
    (2, 100, FALSE, 9500, 7, 'PRF-002-100'),

    (3, 3, TRUE, 500, 20, 'PRF-003-03'),
    (3, 8, TRUE, 1200, 15, 'PRF-003-08'),
    (3, 50, FALSE, 6500, 10, 'PRF-003-50'),
    (3, 100, FALSE, 9500, 7, 'PRF-003-100'),

    (4, 3, TRUE, 500, 20, 'PRF-004-03'),
    (4, 8, TRUE, 1200, 15, 'PRF-004-08'),
    (4, 50, FALSE, 6500, 10, 'PRF-004-50'),
    (4, 100, FALSE, 9500, 7, 'PRF-004-100'),

    (5, 3, TRUE, 500, 20, 'PRF-005-03'),
    (5, 8, TRUE, 1200, 15, 'PRF-005-08'),
    (5, 50, FALSE, 6500, 10, 'PRF-005-50'),
    (5, 100, FALSE, 9500, 7, 'PRF-005-100'),

    (6, 3, TRUE, 500, 20, 'PRF-006-03'),
    (6, 8, TRUE, 1200, 15, 'PRF-006-08'),
    (6, 50, FALSE, 6500, 10, 'PRF-006-50'),
    (6, 100, FALSE, 9500, 7, 'PRF-006-100'),

    (7, 3, TRUE, 500, 20, 'PRF-007-03'),
    (7, 8, TRUE, 1200, 15, 'PRF-007-08'),
    (7, 50, FALSE, 6500, 10, 'PRF-007-50'),
    (7, 100, FALSE, 9500, 7, 'PRF-007-100'),

    (8, 3, TRUE, 500, 20, 'PRF-008-03'),
    (8, 8, TRUE, 1200, 15, 'PRF-008-08'),
    (8, 50, FALSE, 6500, 10, 'PRF-008-50'),
    (8, 100, FALSE, 9500, 7, 'PRF-008-100'),

    (9, 3, TRUE, 500, 20, 'PRF-009-03'),
    (9, 8, TRUE, 1200, 15, 'PRF-009-08'),
    (9, 50, FALSE, 6500, 10, 'PRF-009-50'),
    (9, 100, FALSE, 9500, 7, 'PRF-009-100'),

    (10, 3, TRUE, 500, 20, 'PRF-010-03'),
    (10, 8, TRUE, 1200, 15, 'PRF-010-08'),
    (10, 50, FALSE, 6500, 10, 'PRF-010-50'),
    (10, 100, FALSE, 9500, 7, 'PRF-010-100'),

    (11, 3, TRUE, 500, 20, 'PRF-011-03'),
    (11, 8, TRUE, 1200, 15, 'PRF-011-08'),
    (11, 50, FALSE, 6500, 10, 'PRF-011-50'),
    (11, 100, FALSE, 9500, 7, 'PRF-011-100'),

    (12, 3, TRUE, 500, 20, 'PRF-012-03'),
    (12, 8, TRUE, 1200, 15, 'PRF-012-08'),
    (12, 50, FALSE, 6500, 10, 'PRF-012-50'),
    (12, 100, FALSE, 9500, 7, 'PRF-012-100'),

    (13, 3, TRUE, 500, 20, 'PRF-013-03'),
    (13, 8, TRUE, 1200, 15, 'PRF-013-08'),
    (13, 50, FALSE, 6500, 10, 'PRF-013-50'),
    (13, 100, FALSE, 9500, 7, 'PRF-013-100'),

    (14, 3, TRUE, 500, 20, 'PRF-014-03'),
    (14, 8, TRUE, 1200, 15, 'PRF-014-08'),
    (14, 50, FALSE, 6500, 10, 'PRF-014-50'),
    (14, 100, FALSE, 9500, 7, 'PRF-014-100'),

    (15, 3, TRUE, 500, 20, 'PRF-015-03'),
    (15, 8, TRUE, 1200, 15, 'PRF-015-08'),
    (15, 50, FALSE, 6500, 10, 'PRF-015-50'),
    (15, 100, FALSE, 9500, 7, 'PRF-015-100'),

    (16, 3, TRUE, 500, 20, 'PRF-016-03'),
    (16, 8, TRUE, 1200, 15, 'PRF-016-08'),
    (16, 50, FALSE, 6500, 10, 'PRF-016-50'),
    (16, 100, FALSE, 9500, 7, 'PRF-016-100'),

    (17, 3, TRUE, 500, 20, 'PRF-017-03'),
    (17, 8, TRUE, 1200, 15, 'PRF-017-08'),
    (17, 50, FALSE, 6500, 10, 'PRF-017-50'),
    (17, 100, FALSE, 9500, 7, 'PRF-017-100'),

    (18, 3, TRUE, 500, 20, 'PRF-018-03'),
    (18, 8, TRUE, 1200, 15, 'PRF-018-08'),
    (18, 50, FALSE, 6500, 10, 'PRF-018-50'),
    (18, 100, FALSE, 9500, 7, 'PRF-018-100'),

    (19, 3, TRUE, 500, 20, 'PRF-019-03'),
    (19, 8, TRUE, 1200, 15, 'PRF-019-08'),
    (19, 50, FALSE, 6500, 10, 'PRF-019-50'),
    (19, 100, FALSE, 9500, 7, 'PRF-019-100'),

    (20, 3, TRUE, 500, 20, 'PRF-020-03'),
    (20, 8, TRUE, 1200, 15, 'PRF-020-08'),
    (20, 50, FALSE, 6500, 10, 'PRF-020-50'),
    (20, 100, FALSE, 9500, 7, 'PRF-020-100'),

    (21, 3, TRUE, 500, 20, 'PRF-021-03'),
    (21, 8, TRUE, 1200, 15, 'PRF-021-08'),
    (21, 50, FALSE, 6500, 10, 'PRF-021-50'),
    (21, 100, FALSE, 9500, 7, 'PRF-021-100'),

    (22, 3, TRUE, 500, 20, 'PRF-022-03'),
    (22, 8, TRUE, 1200, 15, 'PRF-022-08'),
    (22, 50, FALSE, 6500, 10, 'PRF-022-50'),
    (22, 100, FALSE, 9500, 7, 'PRF-022-100'),

    (23, 3, TRUE, 500, 20, 'PRF-023-03'),
    (23, 8, TRUE, 1200, 15, 'PRF-023-08'),
    (23, 50, FALSE, 6500, 10, 'PRF-023-50'),
    (23, 100, FALSE, 9500, 7, 'PRF-023-100'),

    (24, 3, TRUE, 500, 20, 'PRF-024-03'),
    (24, 8, TRUE, 1200, 15, 'PRF-024-08'),
    (24, 50, FALSE, 6500, 10, 'PRF-024-50'),
    (24, 100, FALSE, 9500, 7, 'PRF-024-100'),

    (25, 3, TRUE, 500, 20, 'PRF-025-03'),
    (25, 8, TRUE, 1200, 15, 'PRF-025-08'),
    (25, 50, FALSE, 6500, 10, 'PRF-025-50'),
    (25, 100, FALSE, 9500, 7, 'PRF-025-100'),

    (26, 3, TRUE, 500, 20, 'PRF-026-03'),
    (26, 8, TRUE, 1200, 15, 'PRF-026-08'),
    (26, 50, FALSE, 6500, 10, 'PRF-026-50'),
    (26, 100, FALSE, 9500, 7, 'PRF-026-100'),

    (27, 3, TRUE, 500, 20, 'PRF-027-03'),
    (27, 8, TRUE, 1200, 15, 'PRF-027-08'),
    (27, 50, FALSE, 6500, 10, 'PRF-027-50'),
    (27, 100, FALSE, 9500, 7, 'PRF-027-100'),

    (28, 3, TRUE, 500, 20, 'PRF-028-03'),
    (28, 8, TRUE, 1200, 15, 'PRF-028-08'),
    (28, 50, FALSE, 6500, 10, 'PRF-028-50'),
    (28, 100, FALSE, 9500, 7, 'PRF-028-100'),

    (29, 3, TRUE, 500, 20, 'PRF-029-03'),
    (29, 8, TRUE, 1200, 15, 'PRF-029-08'),
    (29, 50, FALSE, 6500, 10, 'PRF-029-50'),
    (29, 100, FALSE, 9500, 7, 'PRF-029-100'),

    (30, 3, TRUE, 500, 20, 'PRF-030-03'),
    (30, 8, TRUE, 1200, 15, 'PRF-030-08'),
    (30, 50, FALSE, 6500, 10, 'PRF-030-50'),
    (30, 100, FALSE, 9500, 7, 'PRF-030-100');

INSERT INTO customers
    (full_name, email, phone, discount_percent)
VALUES
    ('Иван Петров', 'ivan@example.com', '+7-900-000-00-01', 0),
    ('Анна Смирнова', 'anna@example.com', '+7-900-000-00-02', 5),
    ('Алексей Иванов', 'alex@example.com', '+7-900-000-00-03', 10),
    ('Мария Кузнецова', 'maria@example.com', '+7-900-000-00-04', 0),
    ('Дмитрий Соколов', 'dmitry@example.com', '+7-900-000-00-05', 15),
    ('Екатерина Попова', 'kate@example.com', '+7-900-000-00-06', 5),
    ('Максим Волков', 'max@example.com', '+7-900-000-00-07', 0),
    ('Ольга Морозова', 'olga@example.com', '+7-900-000-00-08', 10),
    ('Сергей Новиков', 'sergey@example.com', '+7-900-000-00-09', 0),
    ('Анастасия Федорова', 'nastya@example.com', '+7-900-000-00-10', 20);

INSERT INTO orders (customer_id, status)
VALUES
    (1, 'New'),
    (2, 'Paid'),
    (3, 'In_delivery'),
    (4, 'Completed'),
    (5, 'Cancelled'),
    (6, 'Paid'),
    (7, 'New'),
    (8, 'Completed'),
    (9, 'In_delivery'),
    (1, 'Completed'),
    (2, 'New'),
    (3, 'Paid'),
    (4, 'Cancelled'),
    (5, 'Completed'),
    (6, 'In_delivery');   

INSERT INTO order_items
    (order_id, variant_id, quantity, price)
VALUES
    (1, 3, 1, 6500),
    (1, 8, 1, 9500),
    (2, 6, 2, 1200),
    (2, 11, 1, 6500),
    (3, 15, 1, 6500),
    (4, 20, 1, 9500),
    (4, 22, 2, 1200),
    (5, 27, 1, 6500),
    (6, 31, 1, 6500),
    (6, 34, 1, 1200),
    (7, 39, 2, 500),
    (8, 44, 1, 9500),
    (9, 47, 1, 6500),
    (10, 52, 1, 9500),
    (11, 55, 2, 6500),
    (12, 60, 1, 9500),
    (13, 62, 1, 1200),
    (14, 67, 1, 6500),
    (15, 72, 1, 9500),
    (15, 74, 1, 1200);

INSERT INTO reviews
    (customer_id, product_id, rating, review_text)
VALUES
    (1, 1, 5, 'Отличный аромат, стойкий и насыщенный.'),
    (2, 3, 4, 'Приятный цветочный аромат на каждый день.'),
    (3, 5, 5, 'Классический аромат, очень понравился.'),
    (4, 7, 4, 'Хороший аромат, но хотелось бы большей стойкости.'),
    (5, 9, 5, 'Очень красивый и запоминающийся аромат.'),
    (6, 11, 4, 'Свежий аромат, отлично подходит на каждый день.'),
    (7, 13, 5, 'Интересная композиция, рекомендую.'),
    (8, 15, 5, 'Нежный и приятный аромат.'),
    (9, 17, 4, 'Хороший вариант для повседневного использования.'),
    (10, 19, 5, 'Очень качественный и необычный аромат.'),
    (1, 21, 4, 'Лёгкий свежий аромат, понравился.'),
    (2, 23, 5, 'Очень приятный аромат, покупкой довольна.'),
    (3, 25, 4, 'Классический мужской аромат.'),
    (4, 27, 5, 'Красивый аромат с интересным раскрытием.'),
    (5, 29, 5, 'Стойкий аромат, полностью оправдал ожидания.');

SELECT
    o.order_id,
    c.full_name,
    o.order_date,
    o.status,
    b.brand_name,
    p.product_name,
    pv.volume_ml,
    oi.quantity,
    oi.price
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN product_variants pv
    ON oi.variant_id = pv.variant_id
INNER JOIN products p
    ON pv.product_id = p.product_id
INNER JOIN brands b
    ON p.brand_id = b.brand_id
ORDER BY o.order_id ASC;

SELECT
    c.customer_id,
    c.full_name,
    p.product_name,
    pv.volume_ml,
    o.order_id,
    o.order_date,
    o.status
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
LEFT JOIN product_variants pv
    ON oi.variant_id = pv.variant_id
LEFT JOIN products p
    ON pv.product_id = p.product_id
ORDER BY o.order_id ASC;

SELECT
    ff.family_name,
    p.product_name,
    r.rating,
    r.review_text,
    r.review_date
FROM fragrance_families ff
INNER JOIN products p
    ON ff.family_id = p.family_id
LEFT JOIN reviews r
    ON p.product_id = r.product_id
ORDER BY
    ff.family_name,
    r.rating DESC NULLS LAST;