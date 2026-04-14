-- Mã sách: Kiểu chuỗi cố định 5 ký tự, là Khóa chính.
-- CHAR - Khóa chính

-- Tên sách: Kiểu chuỗi có độ dài linh hoạt (tối đa 200 ký tự), không được để trống.
-- VARCHAR(200) - không được để trống

-- Số lượng: Kiểu số nguyên, phải lớn hơn hoặc bằng 0 (Sử dụng ràng buộc CHECK).
-- INT - CHECK

-- Giá thuê: Kiểu số thập phân chính xác (ví dụ: 10,2), nếu không nhập thì mặc định là 5000.
-- DECIMAL - DEFAULT


-- Tạo cột mới
-- ALTER ....
-- Ngày nhập



CREATE DATABASE book_manager;
USE book_manager;

CREATE TABLE book(
	book_id CHAR(10) PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    quantity INT CHECK (quantity >= 0),
    hire_price DECIMAL(10,2) DEFAULT 5000
);

ALTER TABLE book
ADD COLUMN date_import DATE
AFTER hire_price;

CREATE TABLE BORROW_BOOKS(
	id_borrow INT PRIMARY KEY,
    id_book CHAR(10),
    date_borrow TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_book) REFERENCES book(book_id)
);