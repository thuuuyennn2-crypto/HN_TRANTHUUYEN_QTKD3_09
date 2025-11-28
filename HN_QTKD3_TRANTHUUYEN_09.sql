CREATE DATABASE RestaurantDB;
USE RestaurantDB;

-- Bảng Customers
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    loyalty_level VARCHAR(20)
);

-- Bảng Dishes
CREATE TABLE Dishes (
    dish_id INT AUTO_INCREMENT PRIMARY KEY,
    dish_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2),
    category VARCHAR(50)
);

-- Bảng Orders
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    dish_id INT,
    table_number INT,
    order_date DATETIME,
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (dish_id) REFERENCES Dishes(dish_id)
);
INSERT INTO Customers (customer_name, phone, email, loyalty_level) VALUES
('Nguyen Van An', '0901111111', 'an.nguyen@email.com', 'Gold'),
('Tran Thi Binh', '0902222222', 'binh.tran@email.com', 'Silver'),
('Le Van Cuong', '0903333333', 'cuong.le@email.com', 'New'),
('Pham Thi Dung', '0904444444', 'dung.pham@email.com', 'Gold'),
('Hoang Van Em', '0905555555', 'em.hoang@email.com', 'New'),
('Do Thi Hoa', '0906666666', 'hoa.do@email.com', 'Silver'),
('Vu Van Giang', '0907777777', 'giang.vu@email.com', 'Gold'),
('Bui Thi Hang', '0908888888', 'hang.bui@email.com', 'New'),
('Ngo Van Hung', '0909999999', 'hung.ngo@email.com', 'Silver'),
('Trinh Thi Khoi', '0910000000', 'khoi.trinh@email.com', 'New');
INSERT INTO Dishes (dish_name, price, category) VALUES
('Nem Ran', 50000, 'Khai vi'),
('Salad Nga', 45000, 'Khai vi'),
('Pho Bo', 60000, 'Mon chinh'),
('Bun Cha', 65000, 'Mon chinh'),
('Com Rang Dua Bo', 70000, 'Mon chinh'),
('Bo Bit Tet', 150000, 'Mon chinh'),
('My Y Sot Kem', 120000, 'Mon chinh'),
('Banh Flan', 25000, 'Trang mieng'),
('Che Hat Sen', 30000, 'Trang mieng'),
('Canh Cua Ca Phao', 40000, 'Mon phu');
INSERT INTO Orders (customer_id, dish_id, table_number, order_date, quantity) VALUES
(1, 1, 10, '2024-03-01 12:00:00', 2),
(2, 5, 2,  '2024-03-01 12:15:00', 1),
(3, 2, 3,  '2024-03-01 12:30:00', 3),
(4, 8, 4,  '2024-03-02 18:00:00', 2),
(5, 4, 5,  '2024-03-02 18:30:00', 1),
(6, 1, 6,  '2024-03-02 19:00:00', 2),
(7, 3, 7,  '2024-03-03 12:00:00', 1),
(8, 6, 8,  '2024-03-03 13:00:00', 5),
(9, 7, 9,  '2024-03-04 19:30:00', 2),
(10, 9, 10, '2023-12-20 20:00:00', 1);
-- Cập nhật giá (price) của món "Bo Bit Tet" thành 180000.
UPDATE Dishes 
SET price = 180000
WHERE dish_name = 'Bo Bit Tet';
-- Cập nhật số bàn (table_number) của đơn hàng có order_id = 1 thành 12.
UPDATE Orders 
SET table_number = 12
WHERE order_id = 1;
-- Xóa các đơn hàng trong bảng Orders có năm gọi món (order_date) là 2023.
DELETE FROM Orders
WHERE YEAR(order_date) = 2023;
-- Xóa món ăn có tên "Canh Cua Ca Phao" khỏi bảng Dishes.
DELETE FROM Dishes
WHERE dish_name = 'Canh Cua Ca Phao';
-- Lấy ra danh sách các món ăn thuộc danh mục (category) là "Mon chinh".
SELECT * FROM Dishes
WHERE category = 'Mon chinh';
-- Lấy ra danh sách các khách hàng có hạng thành viên (loyalty_level) là "Gold".
SELECT * FROM Customers
WHERE loyalty_level = 'Gold';
-- Lấy ra các món ăn có giá (price) lớn hơn 100,000.
SELECT * FROM Dishes
WHERE price > 100000;
-- Tìm kiếm các khách hàng có email chứa chữ "gmail" hoặc "email".
SELECT * FROM Customers
WHERE email LIKE '%gmail%' OR email LIKE '%email%';
-- Lấy ra thông tin của 3 đơn hàng mới nhất
SELECT * FROM Orders
ORDER BY order_date DESC
LIMIT 3;
-- Lấy ra danh sách gồm: Tên khách hàng (customer_name), Tên món ăn (dish_name), Số lượng (quantity) và Ngày gọi (order_date).
SELECT c.customer_name, d.dish_name, o.quantity, o.order_date
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Dishes d ON o.dish_id = d.dish_id;
-- Lấy ra tên món ăn và giá tiền của các đơn hàng mà khách hàng "Nguyen Van An" đã gọi.
SELECT 
    d.dish_name,
    d.price
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_details od ON o.order_id = od.order_id
JOIN dishes d ON od.dish_id = d.dish_id
WHERE c.customer_name = 'Nguyen Van An';
-- Hiển thị tên khách hàng và tổng tiền phải trả cho đơn hàng đó (Công thức: price * quantity, đặt tên cột là TotalBill).
SELECT c.customer_name,
       (d.price * o.quantity) AS TotalBill
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Dishes d ON o.dish_id = d.dish_id;
-- Hiển thị danh sách các món ăn thuộc loại "Khai vi" và tên khách hàng đã gọi chúng.
SELECT d.dish_name, c.customer_name
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Dishes d ON o.dish_id = d.dish_id
WHERE d.category = 'Khai vi';
-- Thống kê số lượng món ăn có trong mỗi danh mục (category).
SELECT category_id, COUNT(*) AS so_luong_mon
FROM dishes
GROUP BY category_id;
-- Tính giá trung bình (price) của các món ăn trong thực đơn.
SELECT AVG(price) AS gia_trung_binh
FROM dishes;
-- Tìm những danh mục (category) có từ 2 món ăn trở lên.
SELECT category_id, COUNT(*) AS so_luong_mon
FROM dishes
GROUP BY category_id
HAVING COUNT(*) >= 2;

-- Tìm thông tin món ăn (dish_name, price) có giá cao nhất trong nhà hàng.
SELECT dish_name, price
FROM dishes
WHERE price = (SELECT MAX(price) FROM dishes);

-- Lấy ra danh sách các khách hàng chưa gọi bất cứ món nào.
SELECT customer_id, customer_name
FROM customers
WHERE customer_id NOT IN (
    SELECT DISTINCT customer_id
    FROM orders
);

