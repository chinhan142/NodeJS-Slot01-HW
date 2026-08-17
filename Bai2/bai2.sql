-- [Bài 2 - Khá] Thao tác dữ liệu cơ bản với DML

USE LibraryDB;

-- 1. Xem dữ liệu ban đầu
SELECT * FROM Books;

-- 2. Sử dụng lệnh INSERT để thêm cùng lúc 3 dòng dữ liệu mới vào bảng Books
INSERT INTO Books (Title, Author, PublishedYear) VALUES
('Lập trình Node.js cơ bản', 'Nguyen Van A', 2021),
('Cấu trúc dữ liệu và Giải thuật', 'Tran Van B', 2019),
('Học SQL qua ví dụ thực tế', 'Le Thi C', 2022);

-- 3. Kiểm tra dữ liệu sau khi INSERT
SELECT * FROM Books;

-- 4. Sử dụng lệnh UPDATE kết hợp mệnh đề WHERE để cập nhật lại năm xuất bản (PublishedYear) của một cuốn sách cụ thể dựa theo BookID
UPDATE Books
SET PublishedYear = 2023
WHERE BookID = 1;

-- 5. Kiểm tra dữ liệu sau khi UPDATE
SELECT * FROM Books;

-- 6. Sử dụng lệnh DELETE kết hợp mệnh đề WHERE để xóa một cuốn sách cụ thể khỏi bảng Books theo BookID
DELETE FROM Books
WHERE BookID = 3;

-- 7. Sử dụng lệnh SELECT để đối chiếu dữ liệu sau khi thực hiện các thao tác
SELECT * FROM Books;
