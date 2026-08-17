-- [Bài 1 - Khá] Khởi tạo Database và Cấu trúc bảng

-- 1. Tạo Database tên là LibraryDB
CREATE DATABASE IF NOT EXISTS LibraryDB;

-- 2. Sử dụng cơ sở dữ liệu LibraryDB
USE LibraryDB;

-- 3. Tạo bảng Books với cấu trúc các cột và ràng buộc theo yêu cầu
CREATE TABLE IF NOT EXISTS Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(100),
    PublishedYear INT
);
