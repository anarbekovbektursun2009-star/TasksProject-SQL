CREATE TABLE devices (
  UniquelD SERIAL PRIMARY KEY,
  product_name VARCHAR(100),
  product_company VARCHAR(50),
  price INT NOT NULL
);

CREATE TABLE customers (
  UniquelD SERIAL PRIMARY KEY,
  name VARCHAR(100)
);

CREATE TABLE cheques (
  UniquelD SERIAL PRIMARY KEY,
  device_id INT,
  customer_id INT,
  price INT NOT NULL ,
  date_of_purchase DATE
);

INSERT INTO devices (UniquelD, product_name, product_company, price) VALUES
  (1, 'iPhone 14', 'Apple', 999),
  (2, 'MacBook Pro', 'Apple', 1999),
  (3, 'Galaxy S23', 'Samsung', 849),
  (4, 'ThinkPad X1', 'Lenovo', 1299),
  (5, 'iPad Air', 'Apple', 599),
  (6, 'Galaxy Tab', 'Samsung', 349),
  (7, 'Yoga Laptop', 'Lenovo', 899),
  (8, 'Pixel 7', 'Google', 699),
  (9, 'Surface Pro', 'Microsoft', 1199),
  (10, 'AirPods Pro', 'Apple', 249),
  (11, 'Never bought LAPTOP', 'Sony', 1499);

INSERT INTO customers (UniquelD, name) VALUES
  (1, 'Айгуль Касымова'),
  (2, 'Бакыт Темиров'),
  (3, 'Гулнара Оморова'),
  (5, 'Еркежан Нургазиева'),
  (4, 'Данияр Калыев'),
  (6, 'Жанар Сагынова'),
  (7, 'Калыбек Алиев');

INSERT INTO cheques (UniquelD, device_id, customer_id, price, date_of_purchase) VALUES
  (1, 1, 1, 999, '2024-01-15'),
  (2, 1, 2, 999, '2024-01-20'),
  (3, 2, 1, 1999, '2024-02-01'),
  (4, 3, 3, 849, '2024-02-10'),
  (5, 4, 4, 1299, '2024-02-15'),
  (6, 5, 2, 599, '2024-02-20'),
  (7, 5, 3, 599, '2024-03-01'),
  (8, 6, 5, 349, '2024-03-05'),
  (9, 7, 6, 899, '2024-03-10'),
  (10, 8, 1, 699, '2024-03-15'),
  (11, 9, 2, 1199, '2024-03-20'),
  (12, 1, 4, 999, '2024-03-25'),
  (13, 2, 5, 1999, '2024-04-01'),
  (14, 3, 6, 849, '2024-04-05'),
  (15, 4, 7, 1299, '2024-04-10'),
  (16, 5, 7, 599, '2024-04-15');


SELECT name FROM customers
WHERE UniquelD IN (
    SELECT customer_id FROM cheques
    WHERE device_id IN (
        SELECT UniquelD FROM devices
        WHERE price > (SELECT AVG(price) FROM devices)
    )
);

SELECT product_company FROM devices
WHERE UniquelD NOT IN (
    SELECT device_id FROM cheques
);

SELECT product_name FROM devices
WHERE UniquelD IN (
    SELECT device_id FROM cheques
    GROUP BY device_id
    HAVING COUNT(*) > 1
);

SELECT name FROM customers
WHERE UniquelD IN (
    SELECT customer_id FROM cheques
    WHERE device_id IN (
        SELECT UniquelD FROM devices
        WHERE price = (SELECT MAX(price) FROM devices)
    )
);

SELECT name FROM customers
WHERE UniquelD IN (
    SELECT customer_id FROM cheques
    WHERE device_id IN (
        SELECT UniquelD FROM devices
        WHERE product_company = 'Apple'
    )
);

SELECT name FROM customers
WHERE UniquelD NOT IN (
    SELECT customer_id FROM cheques
    WHERE device_id IN (
        SELECT UniquelD FROM devices
        WHERE price < 500
    )
);

SELECT name FROM customers
WHERE UniquelD IN (
    SELECT customer_id FROM cheques
    GROUP BY customer_id
    HAVING SUM(price) > (
        SELECT AVG(total_sum) FROM (
                                       SELECT SUM(price) as total_sum
                                       FROM cheques
                                       GROUP BY customer_id
                                   ) as customer_totals
    )
);

SELECT product_name FROM devices
WHERE UniquelD = (
    SELECT device_id FROM cheques
    GROUP BY device_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

SELECT product_name, product_company, price FROM devices d1
WHERE price > (
    SELECT AVG(price) FROM devices d2
    WHERE d2.product_company = d1.product_company
);

SELECT name FROM customers
WHERE UniquelD IN (
    SELECT customer_id FROM cheques
    WHERE device_id IN (
        SELECT UniquelD FROM devices
        WHERE product_name LIKE '%LAPTOP%'
    )
);

SELECT product_name, price,
       CASE
           WHEN price > 1000 THEN 'Премиум'
           WHEN price > 500 THEN 'Средний'
           ELSE 'Бюджетный'
           END as category
FROM devices;

SELECT name FROM customers c
WHERE 1 = (
    SELECT COUNT(DISTINCT product_company)
    FROM devices d
             JOIN cheques ch ON d.UniquelD = ch.device_id
    WHERE ch.customer_id = c.UniquelD
);

SELECT product_name FROM devices
WHERE UniquelD IN (
    SELECT device_id FROM cheques
    GROUP BY device_id
    HAVING COUNT(DISTINCT customer_id) = (SELECT COUNT(*) FROM customers)
);