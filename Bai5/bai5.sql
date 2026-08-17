-- [Bài 5 - Xuất sắc] Thiết kế mối quan hệ Database hệ thống

-- Khởi tạo Database quản lý bán hàng (SalesDB)
CREATE DATABASE IF NOT EXISTS SalesDB;
USE SalesDB;

-- 1. Tạo bảng Customers: Gồm CustomerID (PK, Auto Increment), FullName (Not Null), Email
CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(255) NOT NULL,
    Email VARCHAR(255)
);

-- 2. Tạo bảng Orders: Gồm OrderID (PK, Auto Increment), OrderDate (Datetime),
-- và CustomerID đóng vai trò là khóa ngoại (FOREIGN KEY) liên kết đến bảng Customers
CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    OrderDate DATETIME,
    CustomerID INT,
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 3. Viết lệnh chèn dữ liệu mẫu:
-- Thêm 2 khách hàng vào bảng Customers
INSERT INTO Customers (FullName, Email) VALUES
('Nguyen Van X', 'nguyenvanx@gmail.com'),
('Tran Thi Y', 'tranthiy@gmail.com');

-- Thêm 3 đơn hàng vào bảng Orders (trong đó có ít nhất 2 đơn hàng được liên kết với cùng 1 mã khách hàng)
INSERT INTO Orders (OrderDate, CustomerID) VALUES
('2026-08-01 10:00:00', 1),
('2026-08-05 14:30:00', 1),
('2026-08-10 09:15:00', 2);

-- 4. Viết lệnh hiển thị danh sách đơn hàng gồm: Mã đơn hàng, Ngày đặt hàng và Tên khách hàng tương ứng sở hữu đơn hàng đó
SELECT 
    o.OrderID,
    o.OrderDate,
    c.FullName AS CustomerName
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID;
