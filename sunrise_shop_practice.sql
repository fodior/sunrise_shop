-- Sunrise Shop practice database (PostgreSQL)
-- Run in pgAdmin's Query Tool while connected to the sunrise_shop database.

-- 1. Tables
CREATE TABLE customers (
    customer_id  SERIAL        PRIMARY KEY,          -- auto-numbers 1, 2, 3…
    full_name    VARCHAR(100)  NOT NULL,             -- must be filled in
    email        VARCHAR(150)  UNIQUE,               -- no two customers share one
    city         VARCHAR(50),
    joined_on    DATE          DEFAULT CURRENT_DATE  -- today if left blank
);

CREATE TABLE products (
    product_id   SERIAL        PRIMARY KEY,
    product_name VARCHAR(100)  NOT NULL,
    category     VARCHAR(50),
    unit_price   NUMERIC(10,2) CHECK (unit_price >= 0)  -- no negative prices
);

CREATE TABLE orders (
    order_id     SERIAL  PRIMARY KEY,
    customer_id  INTEGER NOT NULL REFERENCES customers(customer_id), -- foreign key
    product_id   INTEGER NOT NULL REFERENCES products(product_id),   -- foreign key
    quantity     INTEGER NOT NULL CHECK (quantity > 0),
    order_date   DATE    NOT NULL
);
-- 2. Sample data + view
INSERT INTO customers (full_name, email, city, joined_on) VALUES
 ('Ada Okafor', 'ada@example.com', 'Lagos', '2026-01-04'),
 ('Kwame Mensah', 'kwame@example.com', 'Accra', '2026-01-19'),
 ('Amina Yusuf', 'amina@example.com', 'Kano', '2026-02-02'),
 ('Chidi Eze', 'chidi@example.com', 'Enugu', '2026-02-15'),
 ('Grace Wanjiru', 'grace@example.com', 'Nairobi', '2026-03-01'),
 ('Tunde Bello', 'tunde@example.com', 'Lagos', '2026-03-09'),
 ('Fatou Diallo', 'fatou@example.com', 'Dakar', '2026-04-12'),
 ('Ngozi Obi', 'ngozi@example.com', 'Abuja', '2026-04-20');

INSERT INTO products (product_name, category, unit_price) VALUES
 ('Wireless Mouse','Electronics',12.50), ('USB-C Charger','Electronics',18.00),
 ('Notebook A5','Stationery',3.20),     ('Gel Pen Pack','Stationery',4.75),
 ('Water Bottle','Home',9.90),          ('Desk Lamp','Home',24.00);

INSERT INTO orders (customer_id, product_id, quantity, order_date) VALUES
 (1,1,2,'2026-01-10'),(2,3,10,'2026-01-22'),(1,2,1,'2026-02-03'),(3,5,3,'2026-02-05'),
 (4,6,1,'2026-02-18'),(2,4,6,'2026-03-02'),(5,1,1,'2026-03-04'),(6,2,2,'2026-03-12'),
 (6,3,5,'2026-03-28'),(7,6,2,'2026-04-15'),(8,5,4,'2026-04-22'),(3,1,3,'2026-05-06'),
 (1,6,1,'2026-05-19'),(5,4,8,'2026-06-01'),(8,2,3,'2026-06-14');

-- A VIEW is a saved query that behaves like a table. Power BI can load it directly.
CREATE VIEW sales_summary AS
SELECT o.order_id, o.order_date, c.full_name, c.city,
       p.product_name, p.category, o.quantity, p.unit_price,
       o.quantity * p.unit_price AS line_total
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN products  p ON p.product_id  = o.product_id;

SELECT * FROM sales_summary ORDER BY order_date;   -- ✓ should return 15 rows