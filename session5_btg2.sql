DROP SCHEMA IF EXISTS btg2 CASCADE;
CREATE SCHEMA btg2;
SET search_path TO btg2;

CREATE TABLE customers (
                           customer_id SERIAL PRIMARY KEY,
                           customer_name VARCHAR(100),
                           city VARCHAR(50)
);

CREATE TABLE orders (
                        order_id SERIAL PRIMARY KEY,
                        customer_id INT REFERENCES customers(customer_id),
                        order_date DATE,
                        total_amount NUMERIC(10,2)
);

CREATE TABLE order_items (
                             item_id SERIAL PRIMARY KEY,
                             order_id INT REFERENCES orders(order_id),
                             product_name VARCHAR(100),
                             quantity INT,
                             price NUMERIC(10,2)
);

INSERT INTO customers (customer_name, city)
VALUES
    ('Nguyễn Văn An', 'Hà Nội'),
    ('Trần Thị Bình', 'Đà Nẵng'),
    ('Lê Hoàng Cường', 'TP. Hồ Chí Minh'),
    ('Phạm Thu Thủy', 'Hải Phòng'),
    ('Vũ Đức Toàn', 'Cần Thơ');

INSERT INTO orders (customer_id, order_date, total_amount)
VALUES
    (1, '2025-11-01', 150.00),
    (2, '2025-11-03', 45.50),
    (1, '2025-11-05', 80.00),
    (4, '2025-11-06', 220.00),
    (3, '2025-11-07', 35.00);

INSERT INTO order_items (order_id, product_name, quantity, price)
VALUES
    (1, 'Bàn phím cơ', 1, 150.00),
    (2, 'Chuột không dây', 1, 45.50),
    (3, 'Tai nghe Bluetooth', 1, 80.00),
    (4, 'Màn hình 27 inch', 1, 220.00),
    (5, 'Cáp USB-C', 2, 17.50);

SELECT c.customer_name as customer_name,o.order_date as order_date,o.total_amount as total_amount FROM customers c join orders o on c.customer_id = o.customer_id;
SELECT sum(o.total_amount) as tong_doanh_thu,
       avg(o.total_amount) as trung_binh_don,
       max(o.total_amount) as max_total_amount,
       min(o.total_amount) as min_total_amount,
       count(o.order_id)   as number_of_order
FROM orders o;

SELECT c.city,sum(o.total_amount) FROM customers c join orders o on c.customer_id = o.customer_id
GROUP BY c.city
HAVING sum(o.total_amount) > 10000;

SELECT c.customer_name,o.order_date,oi.quantity,oi.price FROM customers c join orders o on c.customer_id = o.customer_id
                         join order_items oi on o.order_id = oi.order_id;


Select c1.customer_id,c1.customer_name,sum(o1.total_amount) FROM customers c1 join orders o1 on c1.customer_id = o1.customer_id
group by c1.customer_id, c1.customer_name
having sum(o1.total_amount) >= ALL (SELECT sum(o.total_amount) FROM customers c join orders o on c.customer_id = o.customer_id
                                    group by c.customer_id);

SELECT c.city FROM customers c
UNION
SELECT c1.city FROM customers c1 join orders o on c1.customer_id = o.customer_id

SELECT c.city FROM customers c
INTERSECT
SELECT c1.city FROM customers c1 join orders o on c1.customer_id = o.customer_id

