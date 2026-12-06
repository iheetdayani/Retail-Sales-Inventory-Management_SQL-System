
#q2
SELECT *
FROM Products
WHERE selling_price > 10000;
#q3
SELECT *
FROM Customers
WHERE city = 'Surat';
#q4
SELECT *
FROM Products
WHERE stock_quantity < 20;
#q5
SELECT *
FROM Products
ORDER BY selling_price DESC;
#q6
SELECT COUNT(*) AS total_customers
FROM Customers;
#q7
SELECT AVG(selling_price) AS average_selling_price
FROM Products;
#q8
SELECT SUM(stock_quantity) AS total_stock_quantity
#q9
SELECT MAX(selling_price) AS max_selling_price
FROM Products;
#q10
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM Orders
GROUP BY order_status;
#q11
SELECT product_id,
       SUM(quantity * unit_price) AS total_revenue
FROM Order_Items
GROUP BY product_id;
#q12
SELECT customer_id,
       COUNT(*) AS total_orders
FROM Orders
GROUP BY customer_id
HAVING COUNT(*) > 1;
#q13
SELECT *
FROM Products
WHERE selling_price > (
    SELECT AVG(selling_price)
    FROM Products
);
#q14
SELECT p.product_id,
       p.product_name,
       SUM(o.unit_price * o.quantity) AS total_revenue
FROM Products p
INNER JOIN Order_Items o
    ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name;