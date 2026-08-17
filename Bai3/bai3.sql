-- [Bài 3 - Giỏi] Truy vấn dữ liệu với bộ lọc nâng cao

USE LibraryDB;

-- Bổ sung thêm dữ liệu mẫu để phục vụ kiểm thử truy vấn
INSERT INTO Books (Title, Author, PublishedYear) VALUES
('Lập trình Python nâng cao', 'Nguyen Van A', 2022),
('Lập trình Java Web', 'Pham Van D', 2018),
('Cơ sở dữ liệu Quan hệ', 'Hoang Van E', 2021),
('Hệ quản trị MySQL', 'Nguyen Van A', 2023);

-- Yêu cầu 1: Tìm và hiển thị tất cả các cuốn sách được xuất bản sau năm 2020 (Sử dụng toán tử >)
SELECT * FROM Books
WHERE PublishedYear > 2020;

-- Yêu cầu 2: Tìm các cuốn sách có tên tác giả là 'Nguyen Van A' HOẶC có tiêu đề sách bắt đầu bằng cụm từ 'Lập trình'
-- (Sử dụng toán tử OR và từ khóa LIKE kết hợp ký tự %)
SELECT * FROM Books
WHERE Author = 'Nguyen Van A' OR Title LIKE 'Lập trình%';

-- Yêu cầu 3: Liệt kê danh sách sách và sắp xếp giảm dần theo năm xuất bản, 
-- nếu trùng năm thì sắp xếp tăng dần theo tiêu đề, giới hạn chỉ lấy 2 bản ghi đầu tiên
-- (Sử dụng ORDER BY và LIMIT)
SELECT * FROM Books
ORDER BY PublishedYear DESC, Title ASC
LIMIT 2;
