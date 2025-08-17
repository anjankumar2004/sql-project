-- Step 1: Create Database
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- Step 2: Create Tables
CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    join_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100),
    genre VARCHAR(50),
    available BOOLEAN DEFAULT TRUE
);

CREATE TABLE BorrowedBooks (
    borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    book_id INT,
    borrow_date DATE DEFAULT CURRENT_DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- Step 3: Insert Sample Data
INSERT INTO Members (name, email) VALUES
('Anjan Kumar', 'anjan@example.com'),
('Ravi Sharma', 'ravi@example.com');

INSERT INTO Books (title, author, genre) VALUES
('Clean Code', 'Robert C. Martin', 'Programming'),
('The Alchemist', 'Paulo Coelho', 'Fiction'),
('Database System Concepts', 'Abraham Silberschatz', 'Education');

-- Step 4: Example Queries

-- 1. View all available books
SELECT * FROM Books WHERE available = TRUE;

-- 2. Borrow a book (update availability + insert into BorrowedBooks)
UPDATE Books SET available = FALSE WHERE book_id = 1;
INSERT INTO BorrowedBooks (member_id, book_id) VALUES (1, 1);

-- 3. Return a book
UPDATE Books SET available = TRUE WHERE book_id = 1;
UPDATE BorrowedBooks SET return_date = CURRENT_DATE WHERE borrow_id = 1;

-- 4. List all books borrowed by a member
SELECT m.name, b.title, bb.borrow_date, bb.return_date
FROM Members m
JOIN BorrowedBooks bb ON m.member_id = bb.member_id
JOIN Books b ON bb.book_id = b.book_id
WHERE m.member_id = 1;

-- 5. Most borrowed books
SELECT b.title, COUNT(*) AS times_borrowed
FROM BorrowedBooks bb
JOIN Books b ON bb.book_id = b.book_id
GROUP BY b.title
ORDER BY times_borrowed DESC;
