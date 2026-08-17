-- [Bài 4 - Giỏi] Thay đổi cấu trúc và dọn dẹp Database

USE LibraryDB;

-- 1. Sử dụng lệnh ALTER TABLE với từ khóa ADD COLUMN để bổ sung thêm cột Price (kiểu DECIMAL) vào bảng Books
ALTER TABLE Books
ADD COLUMN Price DECIMAL(10, 2);

-- 2. Sử dụng lệnh ALTER TABLE với từ khóa MODIFY COLUMN để nâng cấp chiều dài dữ liệu của cột Author từ VARCHAR(100) lên VARCHAR(255)
ALTER TABLE Books
MODIFY COLUMN Author VARCHAR(255);

-- Kiểm tra lại cấu trúc bảng Books sau khi cập nhật
DESCRIBE Books;

-- 3. Thực hiện lệnh TRUNCATE TABLE để làm sạch toàn bộ dữ liệu hiện có trong bảng Books,
-- đưa số đếm tự động tăng về ban đầu nhưng vẫn giữ lại khung cấu trúc bảng
TRUNCATE TABLE Books;

-- Kiểm tra đối chiếu dữ liệu sau khi TRUNCATE
SELECT * FROM Books;
