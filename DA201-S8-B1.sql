create database btvnss8;
use btvnss8;
-- Bảng Products
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    price DECIMAL(10,2),
    stock_quantity INT
);
-- Bảng Customers
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(255),
    city VARCHAR(255)
);
-- Bảng Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);
--  Đếm tổng số sản phẩm
SELECT COUNT(*) AS total_products FROM Products;
--  Tổng giá trị tất cả đơn hàng
SELECT SUM(total_amount) AS total_revenue FROM Orders;
--  Giá bán trung bình của tất cả sản phẩm
SELECT AVG(price) AS average_price FROM Products;
-- Giá trị lớn nhất của đơn hàng
SELECT MAX(total_amount) AS max_order_amount FROM Orders;
-- Giá trị nhỏ nhất của đơn hàng
SELECT MIN(total_amount) AS min_order_amount FROM Orders;
-- Đếm khách hàng đến từ Hanoi
SELECT COUNT(*) AS hanoi_customers_count 
FROM Customers
WHERE city = 'Hanoi';

