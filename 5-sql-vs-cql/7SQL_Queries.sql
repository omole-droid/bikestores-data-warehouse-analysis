-- Get product with second highest price
SELECT TOP 1 p.product_id, p.product_name, p.list_price, p.model_year
FROM production.products p
WHERE p.list_price < (SELECT MAX(p.list_price) FROM production.products p)
ORDER BY p.list_price DESC

-- Get Customers with name starting with "U"
SELECT c.customer_id, c.first_name, c.last_name, c.email, c.phone
FROM sales.customers c
WHERE c.first_name LIKE 'u%' OR c.first_name LIKE 'U%'

-- Get Customers who purchased a particular product "Ritchey Timberwolf Frameset - 2016"
SELECT DISTINCT c.customer_id, c.first_name, c.last_name, p.product_name
FROM sales.customers c
INNER JOIN sales.orders o ON c.customer_id = o.customer_id
INNER JOIN sales.order_items oi ON o.order_id = oi.order_id
INNER JOIN production.products p ON oi.product_id = p.product_id
WHERE p.product_name = 'Ritchey Timberwolf Frameset - 2016'

-- Get Top 5 staff by max number of orders processed
SELECT TOP 5 s.staff_id, s.first_name, s.last_name, COUNT(o.order_id) AS no_of_orders
FROM sales.staffs s
INNER JOIN sales.orders o ON s.staff_id = o.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name
ORDER BY no_of_orders DESC

-- Get Top 5 highest selling products
SELECT TOP 5 p.product_id, p.product_name, SUM(oi.quantity) AS units_sold
FROM production.products p
INNER JOIN sales.order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC

-- Get Orders by Year
SELECT 
    YEAR(o.order_date) AS Year,
    COUNT(o.order_id) AS total_orders
FROM sales.orders o
GROUP BY YEAR(o.order_date)
ORDER BY Year;

-- Get Total Sales by Store
SELECT 
    s.store_name,
    ROUND(SUM(oi.quantity * oi.list_price),0) AS total_sales
FROM sales.stores s
JOIN sales.orders o ON s.store_id = o.store_id
JOIN sales.order_items oi ON o.order_id = oi.order_id
GROUP BY s.store_name
ORDER BY total_sales DESC;
