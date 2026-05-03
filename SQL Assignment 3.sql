-- CREATE schema assignment
CREATE SCHEMA assignment;

-- CREATE Customers table in the assignment schema
CREATE TABLE assignment.customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone_number VARCHAR(50),
    registration_date DATE,
    membership_status VARCHAR(10)
);
-- CREATE Products table in the assignment schema
CREATE TABLE assignment.products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2),
    supplier VARCHAR(100),
    stock_quantity INT
);
-- CREATE Sales table in the assignment schema
CREATE TABLE assignment.sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity_sold INT,
    sale_date DATE,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES assignment.customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

-- CREATE Inventory table in the assignment schema
CREATE TABLE assignment.inventory (
    product_id INT PRIMARY KEY,
    stock_quantity INT,
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

-- Inserting data into assignment.Customers table
INSERT INTO assignment.Customers 
(customer_id, first_name, last_name, email, phone_number, registration_date, membership_status) 
VALUES
(1, 'Karen', 'Molina', 'gonzalezkimberly@glass.com', '(728)697-1206', '2020-08-27', 'Bronze'),
(2, 'Elizabeth', 'Archer', 'tramirez@gmail.com', '778.104.6553', '2023-08-28', 'Silver'),
(3, 'Roberta', 'Massey', 'davislori@gmail.com', '+1-365-606-7458x399', '2024-06-12', 'Bronze'),
(4, 'Jacob', 'Adams', 'andrew72@hotmail.com', '246-459-1425x462', '2023-02-10', 'Gold'),
(5, 'Cynthia', 'Lowery', 'suarezkiara@ramsey.com', '001-279-688-8177x4015', '2020-11-13', 'Silver'),
(6, 'Emily', 'King', 'igoodwin@howard.com', '(931)575-5422x5900', '2021-05-01', 'Silver'),
(7, 'Linda', 'Larsen', 'pware@yahoo.com', '289-050-2028x7673', '2021-08-20', 'Silver'),
(8, 'Angela', 'Hanson', 'zanderson@gmail.com', '+1-403-917-3585', '2023-03-17', 'Bronze'),
(9, 'Whitney', 'Wilson', 'norma70@yahoo.com', '001-594-317-6656', '2024-01-27', 'Bronze'),
(10, 'Angela', 'Atkins', 'burnsjorge@medina.org', '344.217.5788', '2025-02-05', 'Silver'),
(11, 'Gary', 'Lucero', 'ssnyder@hotmail.com', '001-842-595-7853', '2024-10-08', 'Silver'),
(12, 'Matthew', 'Romero', 'jennifer22@gmail.com', '556.328.91896', '2022-04-07', 'Bronze'),
(13, 'Ronald', 'Thompson', 'hramos@hayes.biz', '298-487-2483', '2023-07-31', 'Bronze'),
(14, 'Suzanne', 'Anderson', 'michaelcole@ruiz-ware.com', '+1-018-029-7257', '2023-11-02', 'Bronze'),
(15, 'Mary', 'Kelly', 'matthewmurphy@gmail.com', '(845)934-9x286', '2021-01-20', 'Bronze'),
(16, 'John', 'George', 'burnettlauren@gmail.com', '+1-708-200-4286', '2022-05-17', 'Bronze'),
(17, 'James', 'Rodriguez', 'brownbrian@blair-sanford.com', '8826047658', '2022-11-25', 'Gold'),
(18, 'Steven', 'Burnett', 'zblackburn@yahoo.com', '(055)912-6726x1246', '2020-01-28', 'Gold'),
(19, 'Jonathan', 'White', 'millsseth@choi-kelly.org', '755-979-1934x772', '2022-02-06', 'Bronze'),
(20, 'Christopher', 'Santiago', 'heidimaddox@hotmail.com', '118-589-6973x058', '2021-10-16', 'Silver'),
(21, 'John', 'Diaz', 'gsmith@hotmail.com', '369.915.4337', '2022-09-17', 'Gold'),
(22, 'Curtis', 'Rose', 'ryanmartinez@moore.com', '(921)461-2128', '2021-12-14', 'Bronze'),
(23, 'Charles', 'Hughes', 'jonesangela@frank-lynn.com', '(152)603-5387x8994', '2024-07-29', 'Silver'),
(24, 'Sarah', 'Cooke', 'whitedennis@tucker.org', '(641)830-6756x56741', '2024-12-15', 'Bronze'),
(25, 'Luis', 'Harrison', 'melvin70@gmail.com', '516.509.9493', '2021-08-19', 'Silver'),
(26, 'Annette', 'Greene', 'aaron68@hall.com', '(733)734-1847x1078', '2025-04-12', 'Bronze'),
(27, 'Melissa', 'Jacobson', 'becklarry@gmail.com', '562-245-7784x4729', '2023-04-28', 'Bronze'),
(28, 'Julie', 'Gardner', 'adamsrodney@hall.com', '+1-014-029-3206x188', '2024-03-31', 'Gold'),
(29, 'Margaret', 'Taylor', 'lfuller@hotmail.com', '(299)340-8900x297', '2021-09-06', 'Bronze'),
(30, 'Erika', 'Mckee', 'wsmith@gmail.com', '(160)040-7321', '2021-05-25', 'Silver'),
(31, 'Donna', 'Whitney', 'justinnicholson@gmail.com', '7086491657', '2022-08-07', 'Gold'),
(32, 'Kristina', 'Wade', 'ashley30@richards-young.com', '603-604-2831x303', '2024-03-16', 'Silver'),
(33, 'Joshua', 'Green', 'ihartman@yahoo.com', '988-232-8285x00933', '2024-05-14', 'Silver'),
(34, 'John', 'Leblanc', 'herickson@green.info', '229.016.2527x20209', '2022-12-24', 'Silver'),
(35, 'Nicholas', 'Campbell', 'ghernandez@hotmail.com', '(982)215-6626', '2022-06-06', 'Gold'),
(36, 'Christopher', 'Hicks', 'ryan48@gmail.com', '884.881.7758', '2021-04-03', 'Silver'),
(37, 'Craig', 'Miller', 'scampbell@johnson.net', '390-328-7286x021', '2024-04-30', 'Silver'),
(38, 'Jennifer', 'Bailey', 'dwright@hotmail.com', '001-992-011-9250', '2022-09-07', 'Silver'),
(39, 'Emma', 'Davis', 'lisalester@hotmail.com', '911.706.3025', '2021-06-04', 'Gold'),
(40, 'Michael', 'Wilson', 'lmerritt@wallace-wang.com', '462.021.3233', '2025-01-14', 'Bronze'),
(41, 'Sarah', 'Church', 'deniseramos@gmail.com', '(840)285-3653x61868', '2021-03-14', 'Silver'),
(42, 'Carolyn', 'Stevenson', 'george62@garrison.net', '040.179.1155', '2024-07-26', 'Silver'),
(43, 'Sarah', 'Cole', 'amandamartin@hotmail.com', '481-651-5206x4800', '2024-07-27', 'Silver'),
(44, 'Jeremiah', 'Lozano', 'bethany38@lopez.net', '846-327-7426', '2023-01-02', 'Bronze'),
(45, 'Leslie', 'Boyd', 'cartermorgan@scott-franco.com', '+1-583-786-3525', '2022-10-22', 'Silver'),
(46, 'Carrie', 'Anderson', 'stevenlivingston@yahoo.com', '+1-086-709-5530x6149', '2024-08-23', 'Gold'),
(47, 'Jared', 'Davis', 'mooretodd@cook.com', '001-069-544-8807x2397', '2022-08-29', 'Bronze'),
(48, 'James', 'Soto', 'patriciaburns@yahoo.com', '129.857.8193x421', '2023-01-27', 'Gold'),
(49, 'Cody', 'Kline', 'bradfordleslie@hotmail.com', '+1-710-706-3703x7998', '2022-06-28', 'Bronze'),
(50, 'Jennifer', 'Perkins', 'austinowens@hill.info', '762.009.1882', '2020-10-19', 'Silver');

select * from assignment.customers;

-- Inserting data into assignment.Products table
INSERT INTO assignment.Products 
(product_id, product_name, category, price, supplier, stock_quantity) 
VALUES
(1, 'Laptop', 'Electronics', 999.99, 'Dell', 50),
(2, 'Smartphone', 'Electronics', 799.99, 'Samsung', 150),
(3, 'Washing Machine', 'Appliances', 499.99, 'LG', 30),
(4, 'Headphones', 'Accessories', 199.99, 'Sony', 100),
(5, 'Refrigerator', 'Appliances', 1200.00, 'Whirlpool', 40),
(6, 'Smart TV', 'Electronics', 1500.00, 'Samsung', 20),
(7, 'Microwave', 'Appliances', 180.00, 'Panasonic', 75),
(8, 'Blender', 'Appliances', 50.00, 'Ninja', 200),
(9, 'Gaming Console', 'Electronics', 350.00, 'Sony', 60),
(10, 'Wireless Mouse', 'Accessories', 25.00, 'Logitech', 300),
(11, 'Keyboard', 'Accessories', 49.99, 'Logitech', 250),
(12, 'Monitor', 'Electronics', 250.00, 'Acer', 120),
(13, 'External Hard Drive', 'Electronics', 80.00, 'Seagate', 90),
(14, 'Tablet', 'Electronics', 400.00, 'Apple', 70),
(15, 'Smartwatch', 'Electronics', 199.99, 'Apple', 120);

select * from assignment.products;

-- Inserting data into assignment.Sales table
INSERT INTO assignment.Sales 
(sale_id, customer_id, product_id, quantity_sold, sale_date, total_amount) 
VALUES
(1, 1, 1, 1, '2023-07-15', 999.99),
(2, 2, 2, 2, '2023-08-20', 1599.98),
(3, 3, 3, 1, '2023-09-10', 499.99),
(4, 4, 4, 3, '2023-07-25', 599.97),
(5, 5, 5, 1, '2023-06-18', 1200.00),
(6, 6, 6, 1, '2023-10-05', 1500.00),
(7, 7, 7, 1, '2023-08-01', 180.00),
(8, 8, 8, 2, '2023-09-02', 100.00),
(9, 9, 9, 1, '2023-10-10', 350.00),
(10, 10, 10, 3, '2023-11-12', 75.00),
(11, 11, 11, 2, '2023-12-01', 100.00),
(12, 12, 12, 1, '2023-12-07', 250.00),
(13, 13, 13, 1, '2024-01-15', 80.00),
(14, 14, 14, 1, '2024-02-05', 400.00),
(15, 15, 15, 1, '2024-01-05', 199.99);

-- Inserting data into assignment.Inventory table
INSERT INTO assignment.inventory 
(product_id, stock_quantity) 
VALUES
(1, 50),
(2, 150),
(3, 30),
(4, 100),
(5, 40),
(6, 20),
(7, 75),
(8, 200),
(9, 60),
(10, 300),
(11, 250),
(12, 120),
(13, 90),
(14, 70),
(15, 120);

-- Select all data from assignment.Customers table
SELECT * FROM assignment.Customers;

-- Select all data from assignment.Products table
SELECT * FROM assignment.Products;

-- Select all data from assignment.Sales table
SELECT * FROM assignment.Sales;

-- Select all data from assignment.Inventory table
SELECT * FROM assignment.Inventory;


-- quiz 2

SELECT COUNT(*) AS total_products
FROM assignment.products;

-- quiz 3

SELECT product_name, price
FROM assignment.products
WHERE price > 500;


-- quiz 4

SELECT AVG(price) AS average_product_price
FROM assignment.products;

-- quiz 5

SELECT SUM(total_amount) AS total_sales_revenue
FROM assignment.sales;

-- quiz 6

SELECT DISTINCT membership_status
FROM assignment.customers;

-- quiz 7

SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM assignment.customers;

-- quiz 8

SELECT *
FROM assignment.products
WHERE category = 'Electronics';

-- quiz 9

SELECT MAX(price) AS highest_price
FROM assignment.products;

-- quiz 10

SELECT product_id, COUNT(*) AS sale_count
FROM assignment.sales
GROUP BY product_id;

-- quiz 11

SELECT product_id, SUM(quantity_sold) AS total_quantity_sold
FROM assignment.sales
GROUP BY product_id;

-- quiz 12

SELECT MIN(price) AS lowest_price
FROM assignment.products;

-- quiz 13

SELECT DISTINCT c.first_name, c.last_name, p.product_name, p.price
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
JOIN assignment.products p ON s.product_id = p.product_id
WHERE p.price > 1000;

-- quiz 14

SELECT 
    p.product_name, 
    SUM(s.total_amount) AS total_revenue
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_name;

-- quiz 15

SELECT 
    c.customer_id,
    c.first_name, 
    c.last_name, 
    SUM(s.total_amount) AS total_spent
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- quiz 16

SELECT 
    c.first_name, 
    c.last_name, 
    p.product_name, 
    s.quantity_sold
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
JOIN assignment.products p ON s.product_id = p.product_id;

-- quiz 17


SELECT 
    a.first_name AS customer_1_first, 
    a.last_name AS customer_1_last,
    b.first_name AS customer_2_first, 
    b.last_name AS customer_2_last,
    a.membership_status
FROM assignment.customers a
JOIN assignment.customers b 
    ON a.membership_status = b.membership_status
    AND a.customer_id < b.customer_id;


-- quiz 18

SELECT 
    p.product_name, 
    COUNT(s.sale_id) AS total_sales_count
FROM assignment.products p
LEFT JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_name;

-- quiz 19

SELECT product_id, product_name, stock_quantity, supplier
FROM assignment.products
WHERE stock_quantity < 10;

-- quiz 20

SELECT 
    p.product_name, 
    SUM(s.quantity_sold) AS total_units_sold
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_name
HAVING SUM(s.quantity_sold) > 5;

-- quiz 21

SELECT DISTINCT c.first_name, c.last_name
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
JOIN assignment.products p ON s.product_id = p.product_id
WHERE p.category IN ('Electronics', 'Appliances');

-- quiz 22

SELECT 
    p.product_name, 
    SUM(s.total_amount) AS total_sales_revenue
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_name;

-- quiz 23

SELECT DISTINCT 
    c.first_name, 
    c.last_name, 
    s.sale_date
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
WHERE s.sale_date >= '2023-01-01' AND s.sale_date <= '2023-12-31';

-- quiz 24

SELECT 
    c.first_name, 
    c.last_name, 
    SUM(s.total_amount) AS total_spent
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
WHERE s.sale_date BETWEEN '2023-01-01' AND '2023-12-31'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 1;

-- quiz 25

SELECT 
    p.product_name, 
    p.price, 
    p.category,
    s.sale_date
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
ORDER BY p.price DESC
LIMIT 1;

-- quiz 26

SELECT COUNT(DISTINCT customer_id) AS high_value_customer_count
FROM assignment.sales
WHERE total_amount > 500;

-- quiz 27


SELECT 
    SUM(s.total_amount) AS total_gold_revenue
FROM assignment.sales s
JOIN assignment.customers c ON s.customer_id = c.customer_id
WHERE c.membership_status = 'Gold';

-- quiz 28

SELECT 
    p.product_id, 
    p.product_name, 
    i.stock_quantity, 
    p.category
FROM assignment.products p
JOIN assignment.inventory i ON p.product_id = i.product_id
WHERE i.stock_quantity < 10;

-- quiz 29

SELECT 
    c.first_name, 
    c.last_name, 
    SUM(s.quantity_sold) AS total_quantity_bought
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(s.quantity_sold) > 5;

-- quiz 30

SELECT 
    p.product_name, 
    AVG(s.quantity_sold) AS average_quantity_per_sale
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_name;

-- quiz 31

SELECT COUNT(sale_id) AS total_december_sales
FROM assignment.sales
WHERE sale_date BETWEEN '2023-12-01' AND '2023-12-31';

-- quiz 32

SELECT 
    c.first_name, 
    c.last_name, 
    SUM(s.total_amount) AS total_spent_2023
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
WHERE s.sale_date BETWEEN '2023-01-01' AND '2023-12-31'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent_2023 DESC;

-- quiz 33

SELECT DISTINCT 
    p.product_name, 
    p.stock_quantity, 
    p.category
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
WHERE p.stock_quantity < 5;

-- quiz 34

SELECT 
    p.product_name, 
    SUM(s.total_amount) AS total_revenue
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;

-- quiz 35

SELECT DISTINCT 
    c.first_name, 
    c.last_name, 
    c.registration_date, 
    s.sale_date,
    (s.sale_date - c.registration_date) AS days_to_purchase
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
WHERE s.sale_date >= c.registration_date 
  AND (s.sale_date - c.registration_date) <= 7;

-- quiz 36

SELECT 
    p.product_name, 
    p.price, 
    s.sale_date, 
    s.quantity_sold,
    s.total_amount
FROM assignment.sales s
JOIN assignment.products p ON s.product_id = p.product_id
WHERE p.price BETWEEN 100 AND 500;


-- quiz 37

SELECT 
    c.first_name, 
    c.last_name, 
    COUNT(s.sale_id) AS purchase_frequency
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY purchase_frequency DESC
LIMIT 1;

-- quiz 38

SELECT 
    c.first_name, 
    c.last_name, 
    SUM(s.quantity_sold) AS total_items_bought
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_items_bought DESC;

-- quiz 39

(SELECT product_name, stock_quantity, 'Highest Stock' AS status
 FROM assignment.products
 ORDER BY stock_quantity DESC
 LIMIT 1)

UNION ALL

(SELECT product_name, stock_quantity, 'Lowest Stock' AS status
 FROM assignment.products
 ORDER BY stock_quantity ASC
 LIMIT 1);

-- quiz 40

SELECT 
    p.product_name, 
    SUM(s.total_amount) AS total_revenue
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
WHERE p.product_name LIKE '%Phone%'
GROUP BY p.product_id, p.product_name;

-- quiz 41

SELECT 
    c.first_name, 
    c.last_name, 
    p.product_name, 
    s.total_amount
FROM assignment.customers c
INNER JOIN assignment.sales s ON c.customer_id = s.customer_id
INNER JOIN assignment.products p ON s.product_id = p.product_id
WHERE c.membership_status = 'Gold';

-- quiz 42

SELECT 
    p.category, 
    SUM(s.total_amount) AS total_revenue_per_category
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY total_revenue_per_category DESC;

-- quiz 43

SELECT 
    p.product_name,
    EXTRACT(YEAR FROM s.sale_date) AS sale_year,
    EXTRACT(MONTH FROM s.sale_date) AS sale_month,
    SUM(s.total_amount) AS monthly_total_sales
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY 
    p.product_id, 
    p.product_name, 
    sale_year, 
    sale_month
ORDER BY 
    sale_year DESC, 
    sale_month DESC, 
    monthly_total_sales DESC;

-- quiz 44

SELECT DISTINCT 
    p.product_name, 
    i.stock_quantity AS current_inventory
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
JOIN assignment.inventory i ON p.product_id = i.product_id
WHERE i.stock_quantity > 0;

-- quiz 45

SELECT 
    c.first_name, 
    c.last_name, 
    SUM(s.total_amount) AS total_spending
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spending DESC
LIMIT 5;

-- quiz 46


SELECT COUNT(DISTINCT product_id) AS unique_products_sold_2023
FROM assignment.sales
WHERE sale_date BETWEEN '2023-01-01' AND '2023-12-31';

-- quiz 47

SELECT 
    p.product_id, 
    p.product_name, 
    p.category, 
    p.stock_quantity
FROM assignment.products p
WHERE NOT EXISTS (
    SELECT 1 
    FROM assignment.sales s 
    WHERE s.product_id = p.product_id 
    AND s.sale_date >= CURRENT_DATE - INTERVAL '6 months'
);

-- quiz 48

SELECT 
    p.product_name, 
    p.price, 
    SUM(s.quantity_sold) AS total_units_sold
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
WHERE p.price BETWEEN 200 AND 800
GROUP BY p.product_id, p.product_name, p.price
ORDER BY total_units_sold DESC;

-- quiz 49

SELECT 
    c.first_name, 
    c.last_name, 
    SUM(s.total_amount) AS total_spent_2023
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
WHERE s.sale_date >= '2023-01-01' AND s.sale_date <= '2023-12-31'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent_2023 DESC;

-- quiz 50

SELECT 
    p.product_name, 
    p.price, 
    SUM(s.quantity_sold) AS total_units_sold
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
WHERE p.price > 200
GROUP BY p.product_id, p.product_name, p.price
HAVING SUM(s.quantity_sold) > 100;


-- quiz 51

SELECT 
    c.first_name, 
    c.last_name, 
    SUM(s.total_amount) AS total_spent
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(s.total_amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(total_amount) AS customer_total
        FROM assignment.sales
        GROUP BY customer_id
    ) AS subquery
);

-- quiz 52

SELECT 
    product_name, 
    price, 
    category
FROM assignment.products
WHERE price > (SELECT AVG(price) FROM assignment.products)
ORDER BY price DESC;

-- quiz 53

SELECT 
    c.customer_id, 
    c.first_name, 
    c.last_name, 
    c.email
FROM assignment.customers c
LEFT JOIN assignment.sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL;

-- quiz 54

SELECT 
    p.product_id, 
    p.product_name, 
    p.category, 
    p.stock_quantity
FROM assignment.products p
LEFT JOIN assignment.sales s ON p.product_id = s.product_id
WHERE s.sale_id IS NULL;

-- quiz 55

SELECT 
    c.first_name, 
    c.last_name, 
    s.total_amount, 
    s.sale_date
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
ORDER BY s.total_amount DESC
LIMIT 1;

-- quiz 56


SELECT 
    p.product_name, 
    SUM(s.total_amount) AS total_product_sales
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(s.total_amount) > (
    SELECT AVG(product_total)
    FROM (
        SELECT SUM(total_amount) AS product_total
        FROM assignment.sales
        GROUP BY product_id
    ) AS average_sales_subquery
);


-- quiz 57

SELECT 
    first_name, 
    last_name, 
    registration_date
FROM assignment.customers
WHERE registration_date < (
    SELECT TO_TIMESTAMP(AVG(EXTRACT(EPOCH FROM registration_date)))::DATE 
    FROM assignment.customers
)
ORDER BY registration_date ASC;

-- quiz 58

SELECT 
    p1.product_name, 
    p1.category, 
    p1.price
FROM assignment.products p1
WHERE p1.price > (
    SELECT AVG(p2.price) 
    FROM assignment.products p2 
    WHERE p2.category = p1.category
)
ORDER BY p1.category, p1.price DESC;

-- quiz 59

SELECT 
    c.first_name, 
    c.last_name, 
    SUM(s.total_amount) AS total_spent
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(s.total_amount) > (
    SELECT SUM(total_amount) 
    FROM assignment.sales 
    WHERE customer_id = 10
);

-- quiz 60

SELECT 
    p.product_name, 
    SUM(s.quantity_sold) AS total_units_sold
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(s.quantity_sold) > (
    SELECT AVG(product_total_qty)
    FROM (
        SELECT SUM(quantity_sold) AS product_total_qty
        FROM assignment.sales
        GROUP BY product_id
    ) AS subquery
);


-- quiz 61

WITH CustomerSpending AS (
    
    SELECT 
        c.customer_id,
        c.first_name,
        c.last_name,
        SUM(s.total_amount) AS total_lifetime_spend
    FROM assignment.customers c
    JOIN assignment.sales s ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)

SELECT 
    first_name, 
    last_name, 
    total_lifetime_spend
FROM CustomerSpending
ORDER BY total_lifetime_spend DESC
LIMIT 5;

-- quiz 62

WITH ProductSalesVolume AS (
    
    SELECT 
        p.product_id,
        p.product_name,
        SUM(s.quantity_sold) AS total_units
    FROM assignment.products p
    JOIN assignment.sales s ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
)

SELECT 
    product_name, 
    total_units
FROM ProductSalesVolume
ORDER BY total_units DESC
LIMIT 3;

-- quiz 63

WITH CategoryRevenue AS (
    
    SELECT 
        p.category,
        SUM(s.total_amount) AS total_revenue
    FROM assignment.products p
    JOIN assignment.sales s ON p.product_id = s.product_id
    GROUP BY p.category
)

SELECT 
    category, 
    total_revenue
FROM CategoryRevenue
ORDER BY total_revenue DESC
LIMIT 1;

-- quiz 64

WITH CustomerPurchaseCount AS (
    
    SELECT 
        c.customer_id,
        c.first_name,
        c.last_name,
        COUNT(s.sale_id) AS total_orders
    FROM assignment.customers c
    JOIN assignment.sales s ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)

SELECT 
    first_name, 
    last_name, 
    total_orders
FROM CustomerPurchaseCount
WHERE total_orders > 2;


-- quiz 65

WITH ProductTotals AS (
    
    SELECT 
        p.product_id,
        p.product_name,
        SUM(s.quantity_sold) AS total_units
    FROM assignment.products p
    JOIN assignment.sales s ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
)

SELECT 
    product_name, 
    total_units
FROM ProductTotals
WHERE total_units > (SELECT AVG(total_units) FROM ProductTotals);

-- quiz 66

WITH CustomerSpending AS (
    
    SELECT 
        c.customer_id,
        c.first_name,
        c.last_name,
        SUM(s.total_amount) AS lifetime_spent
    FROM assignment.customers c
    JOIN assignment.sales s ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)

SELECT 
    first_name, 
    last_name, 
    lifetime_spent
FROM CustomerSpending
WHERE lifetime_spent > (SELECT AVG(lifetime_spent) FROM CustomerSpending);

-- quiz 67

WITH ProductRevenue AS (
    
    SELECT 
        p.product_id,
        p.product_name,
        p.category,
        SUM(s.total_amount) AS total_revenue
    FROM assignment.products p
    JOIN assignment.sales s ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name, p.category
)

SELECT 
    product_name, 
    category, 
    total_revenue
FROM ProductRevenue
ORDER BY total_revenue DESC;


-- quiz 68

WITH MonthlySales AS (
    
    SELECT 
        TO_CHAR(sale_date, 'YYYY-MM') AS month_year,
        SUM(total_amount) AS monthly_revenue
    FROM assignment.sales
    GROUP BY TO_CHAR(sale_date, 'YYYY-MM')
)

SELECT 
    month_year, 
    monthly_revenue
FROM MonthlySales
ORDER BY monthly_revenue DESC
LIMIT 1;

-- quiz 69


WITH ProductCustomerCount AS (
    
    SELECT 
        p.product_id,
        p.product_name,
        COUNT(DISTINCT s.customer_id) AS unique_customer_count
    FROM assignment.products p
    JOIN assignment.sales s ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
)

SELECT 
    product_name, 
    unique_customer_count
FROM ProductCustomerCount
WHERE unique_customer_count > 3;

-- quiz 70

WITH ProductVolume AS (
    
    SELECT 
        p.product_id,
        p.product_name,
        SUM(s.quantity_sold) AS total_units
    FROM assignment.products p
    JOIN assignment.sales s ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
)

SELECT 
    product_name, 
    total_units
FROM ProductVolume
WHERE total_units < (SELECT AVG(total_units) FROM ProductVolume);

-- quiz 71

SELECT 
    c.first_name, 
    c.last_name, 
    SUM(s.total_amount) AS total_spent,
    RANK() OVER (ORDER BY SUM(s.total_amount) DESC) as spending_rank
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- quiz 72

SELECT 
    p.product_name, 
    SUM(s.quantity_sold) AS total_units_sold,
    RANK() OVER (ORDER BY SUM(s.quantity_sold) DESC) as sales_rank
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name;

-- quiz 73

WITH RankedCustomers AS (
    SELECT 
        c.first_name, 
        c.last_name, 
        SUM(s.total_amount) AS total_spent,
        DENSE_RANK() OVER (ORDER BY SUM(s.total_amount) DESC) as rnk
    FROM assignment.customers c
    JOIN assignment.sales s ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)
SELECT first_name, last_name, total_spent
FROM RankedCustomers
WHERE rnk = 3;

-- quiz 74

WITH RankedProducts AS (
    SELECT 
        product_name, 
        category, 
        price,
        DENSE_RANK() OVER (ORDER BY price DESC) as price_rank
    FROM assignment.products
)
SELECT product_name, category, price
FROM RankedProducts
WHERE price_rank = 2;

-- quiz 75

SELECT 
    category,
    product_name, 
    price,
    RANK() OVER (
        PARTITION BY category 
        ORDER BY price DESC
    ) as category_price_rank
FROM assignment.products;


-- quiz 76

SELECT 
    c.first_name, 
    c.last_name, 
    COUNT(s.sale_id) AS total_purchases,
    RANK() OVER (ORDER BY COUNT(s.sale_id) DESC) as loyalty_rank
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- quiz 77

SELECT 
    sale_id,
    sale_date,
    total_amount,
    SUM(total_amount) OVER (ORDER BY sale_date) AS running_total
FROM assignment.sales
ORDER BY sale_date;


-- quiz 78

SELECT 
    sale_id,
    sale_date,
    total_amount AS current_sale_amount,
    LAG(total_amount) OVER (ORDER BY sale_date) AS previous_sale_amount
FROM assignment.sales
ORDER BY sale_date;

-- quiz 79

SELECT 
    sale_id,
    sale_date,
    total_amount AS current_sale_amount,
    LEAD(total_amount) OVER (ORDER BY sale_date) AS next_sale_amount
FROM assignment.sales
ORDER BY sale_date;

-- quiz 80

SELECT 
    c.first_name, 
    c.last_name, 
    SUM(s.total_amount) AS total_spent,
    NTILE(4) OVER (ORDER BY SUM(s.total_amount) DESC) AS spending_quartile
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- quiz 81

SELECT 
    c.first_name, 
    c.last_name, 
    COUNT(DISTINCT p.category) AS categories_purchased
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
JOIN assignment.products p ON s.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(DISTINCT p.category) > 1;

-- quiz 82

SELECT 
    c.first_name, 
    c.last_name, 
    c.registration_date, 
    s.sale_date,
    (s.sale_date - c.registration_date) AS days_to_first_purchase
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
WHERE s.sale_date BETWEEN c.registration_date AND (c.registration_date + INTERVAL '7 days')
ORDER BY days_to_first_purchase ASC;

-- quiz 83

SELECT 
    product_name, 
    category, 
    stock_quantity
FROM assignment.products
WHERE stock_quantity < (SELECT AVG(stock_quantity) FROM assignment.products);

-- quiz 84

SELECT 
    c.first_name, 
    c.last_name, 
    p.product_name, 
    COUNT(s.sale_id) AS times_purchased
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
JOIN assignment.products p ON s.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name, p.product_name
HAVING COUNT(s.sale_id) > 1;

-- quiz 85

SELECT 
    p.category, 
    SUM(s.total_amount) AS total_revenue
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- quiz 86

WITH ProductSalesRank AS (
    SELECT 
        p.product_name, 
        SUM(s.quantity_sold) AS total_units,
        DENSE_RANK() OVER (ORDER BY SUM(s.quantity_sold) DESC) as sales_rank
    FROM assignment.products p
    JOIN assignment.sales s ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT product_name, total_units, sales_rank
FROM ProductSalesRank
WHERE sales_rank <= 3;

-- quiz 87

SELECT DISTINCT 
    c.first_name, 
    c.last_name, 
    p.product_name, 
    p.price
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
JOIN assignment.products p ON s.product_id = p.product_id
WHERE p.price = (SELECT MAX(price) FROM assignment.products);

-- quiz 88

SELECT 
    p.product_name, 
    COUNT(DISTINCT s.customer_id) AS unique_customer_count
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
ORDER BY unique_customer_count DESC;

-- quiz 89

SELECT 
    c.first_name, 
    c.last_name, 
    s.sale_id, 
    s.total_amount
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
WHERE s.total_amount > (SELECT AVG(total_amount) FROM assignment.sales)
ORDER BY s.total_amount DESC;

-- quiz 90

WITH CustomerTotals AS (
    SELECT 
        customer_id, 
        SUM(quantity_sold) AS total_qty
    FROM assignment.sales
    GROUP BY customer_id
)
SELECT 
    c.first_name, 
    c.last_name, 
    ct.total_qty
FROM assignment.customers c
JOIN CustomerTotals ct ON c.customer_id = ct.customer_id
WHERE ct.total_qty > (SELECT AVG(total_qty) FROM CustomerTotals);

-- quiz 91

WITH CustomerSpending AS (
    SELECT 
        c.first_name, 
        c.last_name, 
        SUM(s.total_amount) AS total_spent,
        PERCENT_RANK() OVER (ORDER BY SUM(s.total_amount) DESC) as spending_percentile
    FROM assignment.customers c
    JOIN assignment.sales s ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)
SELECT 
    first_name, 
    last_name, 
    total_spent
FROM CustomerSpending
WHERE spending_percentile <= 0.10;

-- quiz 92

WITH ProductRevenue AS (
    SELECT 
        p.product_name, 
        SUM(s.total_amount) AS product_total,
        SUM(SUM(s.total_amount)) OVER (ORDER BY SUM(s.total_amount) DESC) AS running_total,
        SUM(SUM(s.total_amount)) OVER () AS grand_total
    FROM assignment.products p
    JOIN assignment.sales s ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT 
    product_name, 
    product_total,
    (running_total / grand_total) * 100 AS cumulative_revenue_percent
FROM ProductRevenue
WHERE (running_total - product_total) / grand_total < 0.50;

-- quiz 93

WITH MonthlySales AS (
    SELECT DISTINCT
        customer_id,
        EXTRACT(MONTH FROM sale_date) AS sale_month,
        EXTRACT(YEAR FROM sale_date) AS sale_year
    FROM assignment.sales
),
ConsecutiveCheck AS (
    SELECT 
        customer_id,
        sale_month,
        sale_year,
        LAG(sale_month) OVER (PARTITION BY customer_id ORDER BY sale_year, sale_month) AS prev_month,
        LAG(sale_year) OVER (PARTITION BY customer_id ORDER BY sale_year, sale_month) AS prev_year
    FROM MonthlySales
)
SELECT DISTINCT
    c.first_name,
    c.last_name
FROM assignment.customers c
JOIN ConsecutiveCheck cc ON c.customer_id = cc.customer_id
WHERE (cc.sale_year = cc.prev_year AND cc.sale_month = cc.prev_month + 1)
   OR (cc.sale_year = cc.prev_year + 1 AND cc.sale_month = 1 AND cc.prev_month = 12);

-- quiz 94

SELECT 
    p.product_name, 
    p.stock_quantity, 
    SUM(s.quantity_sold) AS total_units_sold,
    ABS(p.stock_quantity - SUM(s.quantity_sold)) AS stock_sales_diff
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name, p.stock_quantity
ORDER BY stock_sales_diff DESC;


-- quiz 95

WITH TierAnalysis AS (
    SELECT 
        c.first_name, 
        c.last_name, 
        c.membership_tier,
        SUM(s.total_amount) AS customer_total_spent,
        AVG(SUM(s.total_amount)) OVER (PARTITION BY c.membership_tier) AS tier_avg_spending
    FROM assignment.customers c
    JOIN assignment.sales s ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, c.membership_tier
)
SELECT 
    first_name, 
    last_name, 
    membership_tier, 
    customer_total_spent, 
    tier_avg_spending
FROM TierAnalysis
WHERE customer_total_spent > tier_avg_spending;

-- quiz 96


WITH CategorySales AS (
    SELECT 
        p.product_name, 
        p.category, 
        SUM(s.quantity_sold) AS units_sold,
        AVG(SUM(s.quantity_sold)) OVER (PARTITION BY p.category) AS category_avg_sales
    FROM assignment.products p
    JOIN assignment.sales s ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name, p.category
)
SELECT 
    product_name, 
    category, 
    units_sold, 
    category_avg_sales
FROM CategorySales
WHERE units_sold > category_avg_sales;


-- quiz 97

SELECT 
    c.first_name, 
    c.last_name, 
    MAX(s.total_amount) AS largest_single_purchase,
    SUM(s.total_amount) AS total_lifetime_spending,
    (MAX(s.total_amount) / SUM(s.total_amount)) * 100 AS purchase_ratio_percentage
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY purchase_ratio_percentage DESC
LIMIT 1;

-- quiz 98  

WITH CategoryRankings AS (
    SELECT 
        p.category,
        p.product_name,
        SUM(s.quantity_sold) AS units_sold,
        DENSE_RANK() OVER (PARTITION BY p.category ORDER BY SUM(s.quantity_sold) DESC) as internal_rank
    FROM assignment.products p
    JOIN assignment.sales s ON p.product_id = s.product_id
    GROUP BY p.category, p.product_id, p.product_name
)
SELECT 
    category,
    product_name,
    units_sold,
    internal_rank
FROM CategoryRankings
WHERE internal_rank <= 3;

-- quiz 99

WITH CustomerSpending AS (
    SELECT 
        c.first_name, 
        c.last_name, 
        SUM(s.total_amount) AS total_spent,
        RANK() OVER (ORDER BY SUM(s.total_amount) DESC) as spend_rank
    FROM assignment.customers c
    JOIN assignment.sales s ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)
SELECT 
    first_name, 
    last_name, 
    total_spent
FROM CustomerSpending
WHERE spend_rank = 1;

-- quiz 100

SELECT 
    p.product_name
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
HAVING COUNT(DISTINCT EXTRACT(YEAR FROM s.sale_date)) = (
    SELECT COUNT(DISTINCT EXTRACT(YEAR FROM sale_date)) 
    FROM assignment.sales
);

-- quiz 101

SELECT 
    product_name, 
    price,
    CASE 
        WHEN price > 1000 THEN 'Expensive'
        WHEN price BETWEEN 500 AND 1000 THEN 'Moderate'
        ELSE 'Affordable'
    END AS price_category
FROM assignment.products;

-- quiz 102

update
assignment.customers c
SET customer_level = CASE 
    WHEN spending_data.total_spent > 20000 THEN 'VIP'
    WHEN spending_data.total_spent BETWEEN 10000 AND 20000 THEN 'Regular'
    ELSE 'New'
END
FROM (
    SELECT customer_id, SUM(total_amount) AS total_spent
    FROM assignment.sales
    GROUP BY customer_id
) AS spending_data
WHERE c.customer_id = spending_data.customer_id;

-- quiz 103

UPDATE assignment.products
SET stock_status = CASE 
    WHEN stock_quantity <= 10 THEN 'Low Stock'
    ELSE 'Sufficient Stock'
END;

-- quiz 104

SELECT 
    first_name, 
    last_name, 
    registration_date,
    EXTRACT(YEAR FROM registration_date) AS registration_year
FROM assignment.customers;

--quiz 105

SELECT 
    EXTRACT(YEAR FROM registration_date) AS registration_year,
    COUNT(customer_id) AS total_new_customers
FROM assignment.customers
GROUP BY registration_year
ORDER BY registration_year DESC;


-- quiz 106


SELECT 
    EXTRACT(YEAR FROM sale_date) AS sale_year,
    EXTRACT(MONTH FROM sale_date) AS sale_month,
    SUM(total_amount) AS monthly_revenue
FROM assignment.sales
GROUP BY sale_year, sale_month
ORDER BY sale_year DESC, sale_month DESC;

-- quiz 107

SELECT 
    sale_id,
    customer_id,
    product_id,
    quantity_sold,
    total_amount,
    sale_date
FROM assignment.sales
WHERE EXTRACT(YEAR FROM sale_date) = 2023;

-- quiz 108


SELECT 
    EXTRACT(YEAR FROM sale_date) AS sale_year,
    SUM(total_amount) AS yearly_revenue
FROM assignment.sales
GROUP BY sale_year
ORDER BY sale_year DESC;

-- quiz 109

SELECT 
    first_name, 
    last_name, 
    registration_date,
    CURRENT_DATE - registration_date AS days_registered
FROM assignment.customers
ORDER BY days_registered DESC;

-- quiz 110

SELECT 
    sale_id,
    customer_id,
    total_amount,
    sale_date,
    EXTRACT(YEAR FROM sale_date) AS sale_year,
    EXTRACT(MONTH FROM sale_date) AS sale_month
FROM assignment.sales
ORDER BY sale_year DESC, sale_month DESC;

-- quiz 111

SELECT 
    first_name, 
    last_name, 
    COALESCE(email, 'No Email Provided') AS contact_email
FROM assignment.customers;


-- quiz 112

SELECT 
    first_name, 
    last_name, 
    registration_date
FROM assignment.customers
WHERE email IS NULL;

-- quiz 113

SELECT 
    product_name, 
    price, 
    stock_quantity
FROM assignment.products
WHERE product_id NOT IN (
    SELECT DISTINCT product_id 
    FROM assignment.sales
);


-- quiz 114

SELECT 
    first_name, 
    last_name, 
    email,
    registration_date
FROM assignment.customers
WHERE customer_id NOT IN (
    SELECT DISTINCT customer_id 
    FROM assignment.sales
    WHERE customer_id IS NOT NULL
);

-- quiz 115

UPDATE assignment.products
SET price_category = CASE 
    WHEN price >= 1500 THEN 'Premium'
    WHEN price BETWEEN 600 AND 1499 THEN 'Standard'
    ELSE 'Budget'
END;

-- quiz 116

CREATE OR REPLACE FUNCTION get_high_performing_products(min_rev DECIMAL)
RETURNS TABLE(
    p_name VARCHAR,
    total_revenue DECIMAL
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        p.product_name,
        SUM(s.total_amount)
    FROM assignment.products p
    JOIN assignment.sales s ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
    HAVING SUM(s.total_amount) > min_rev;
END;
$$ LANGUAGE plpgsql;

-- quiz 117

CREATE OR REPLACE FUNCTION get_customer_total_spend(target_id INT)
RETURNS DECIMAL AS $$
DECLARE
    total_spent DECIMAL;
BEGIN
    SELECT SUM(total_amount)
    INTO total_spent
    FROM assignment.sales
    WHERE customer_id = target_id;

    
    RETURN COALESCE(total_spent, 0.00);
END;
$$ LANGUAGE plpgsql;


-- quiz 118

CREATE OR REPLACE FUNCTION get_order_count_in_range(start_date DATE, end_date DATE)
RETURNS INT AS $$
DECLARE
    order_count INT;
BEGIN
    SELECT COUNT(sale_id)
    INTO order_count
    FROM assignment.sales
    WHERE sale_date BETWEEN start_date AND end_date;

    RETURN order_count;
END;
$$ LANGUAGE plpgsql;

-- quiz 119

CREATE OR REPLACE PROCEDURE insert_new_sale(
    p_customer_id INT,
    p_product_id INT,
    p_quantity INT,
    p_total_amount DECIMAL,
    p_sale_date DATE DEFAULT CURRENT_DATE
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO assignment.sales (
        customer_id, 
        product_id, 
        quantity_sold, 
        total_amount, 
        sale_date
    )
    VALUES (
        p_customer_id, 
        p_product_id, 
        p_quantity, 
        p_total_amount, 
        p_sale_date
    );
    
    COMMIT;
END;
$$;

-- quiz 120

CREATE INDEX idx_sales_product_id 
ON assignment.sales(product_id);

-- quiz 121

CREATE INDEX idx_customers_reg_date 
ON assignment.customers(registration_date);

-- quiz 122


INSERT INTO assignment.sales (sale_id, customer_id, product_id, quantity_sold, total_amount, sale_date)
VALUES (501, 5, 10, 2, 1598.00, '2026-04-26');


UPDATE assignment.products
SET stock_quantity = stock_quantity - 2
WHERE product_id = 10;

COMMIT;

-- quiz 123


UPDATE assignment.customers
    SET email = 'new.contact@karuritech.co.ke'
    WHERE customer_id = 1;


    IF NOT EXISTS (
        SELECT 1 FROM assignment.customers 
        WHERE customer_id = 1 AND email LIKE '%@%'
    ) THEN
        RAISE NOTICE 'Invalid email format detected. Rolling back changes...';
        ROLLBACK;
    ELSE
        RAISE NOTICE 'Email validated successfully. Committing changes...';
        COMMIT;
    END IF;
END $$;


-- quiz 124

CREATE VIEW assignment.product_revenue_summary AS
SELECT 
    p.product_id,
    p.product_name,
    p.price_category,
    SUM(s.total_amount) AS total_revenue,
    SUM(s.quantity_sold) AS units_sold
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name, p.price_category;


-- quiz 125

CREATE VIEW assignment.customer_spending_summary AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    SUM(s.total_amount) AS total_lifetime_spend,
    COUNT(s.sale_id) AS total_orders_placed
FROM assignment.customers c
LEFT JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

SELECT first_name AS combined_entry
FROM assignment.customers
UNION
SELECT product_name
FROM assignment.products
ORDER BY combined_entry ASC