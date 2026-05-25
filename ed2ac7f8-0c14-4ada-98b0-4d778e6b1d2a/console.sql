CREATE DATABASE library_management;
-- 1. Bảng Thể loại
CREATE TABLE Categories (
                            category_id SERIAL PRIMARY KEY,
                            category_name VARCHAR(100) UNIQUE NOT NULL,
                            description TEXT
);

-- 2. Bảng Tác giả
CREATE TABLE Authors (
                         author_id SERIAL PRIMARY KEY,
                         author_name VARCHAR(100) NOT NULL,
                         biography TEXT
);

-- 3. Bảng Sách
CREATE TABLE Books (
                       book_id SERIAL PRIMARY KEY,
                       isbn VARCHAR(20) UNIQUE NOT NULL,
                       title VARCHAR(255) NOT NULL,
                       publish_year INT,
                       publisher VARCHAR(100),
                       total_copies INT CHECK (total_copies >= 0),
                       available_copies INT CHECK (available_copies >= 0),
                       category_id INT
);

-- 4. Bảng Tác giả - Sách (Quan hệ N-N)
CREATE TABLE Book_Authors (
                              book_id INT,
                              author_id INT,
                              PRIMARY KEY (book_id, author_id)
);

-- 5. Bảng Thành viên
CREATE TABLE Members (
                         member_id SERIAL PRIMARY KEY,
                         full_name VARCHAR(100) NOT NULL,
                         email VARCHAR(100) UNIQUE NOT NULL,
                         phone VARCHAR(15),
                         birth_date DATE,
                         address TEXT,
                         status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'inactive')),
                         join_date DATE DEFAULT CURRENT_DATE
);

-- 6. Bảng Phiếu mượn
CREATE TABLE BorrowRecords (
                               record_id SERIAL PRIMARY KEY,
                               member_id INT,
                               borrow_date DATE DEFAULT CURRENT_DATE,
                               due_date DATE NOT NULL,
                               actual_return_date DATE
);

-- 7. Bảng Chi tiết mượn (Quan hệ N-N)
CREATE TABLE BorrowDetails (
                               record_id INT,
                               book_id INT,
                               PRIMARY KEY (record_id, book_id)
);
-- Khóa ngoại cho Books (Sách thuộc 1 thể loại)
ALTER TABLE Books
    ADD CONSTRAINT fk_book_category FOREIGN KEY (category_id) REFERENCES Categories(category_id);

-- Khóa ngoại cho Book_Authors (Nhiều tác giả - Nhiều sách)
ALTER TABLE Book_Authors
    ADD CONSTRAINT fk_ba_book FOREIGN KEY (book_id) REFERENCES Books(book_id),
    ADD CONSTRAINT fk_ba_author FOREIGN KEY (author_id) REFERENCES Authors(author_id);

-- Khóa ngoại cho BorrowRecords (Thành viên mượn sách)
ALTER TABLE BorrowRecords
    ADD CONSTRAINT fk_br_member FOREIGN KEY (member_id) REFERENCES Members(member_id);

-- Khóa ngoại cho BorrowDetails (Chi tiết các sách trong 1 phiếu mượn)
ALTER TABLE BorrowDetails
    ADD CONSTRAINT fk_bd_record FOREIGN KEY (record_id) REFERENCES BorrowRecords(record_id),
    ADD CONSTRAINT fk_bd_book FOREIGN KEY (book_id) REFERENCES Books(book_id);