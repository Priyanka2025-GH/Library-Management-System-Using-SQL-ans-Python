
-- LIBRARY MANAGEMENT SYSTEM USING SQL

-- Create Database
CREATE DATABASE library_management;
USE library_management;

-- Create Books Table

CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    total_copies INT NOT NULL,
    available_copies INT NOT NULL
);

-- Insert Books Data

INSERT INTO books (title, author, category, total_copies, available_copies)
VALUES
('Python Programming', 'Guido van Rossum', 'Programming', 10, 10),
('SQL Basics', 'John Smith', 'Database', 8, 8),
('Java Complete Reference', 'Herbert Schildt', 'Programming', 6, 6),
('Data Structures', 'Mark Allen', 'Computer Science', 5, 5),
('Machine Learning', 'Tom Mitchell', 'AI', 4, 4),
('C Programming', 'Dennis Ritchie', 'Programming', 7, 7),
('Operating System', 'Abraham Silberschatz', 'Computer Science', 5, 5),
('Computer Networks', 'Andrew Tanenbaum', 'Networking', 6, 6),
('Web Development', 'David Miller', 'Web', 9, 9),
('Artificial Intelligence', 'Stuart Russell', 'AI', 3, 3);

SELECT * FROM books;

-- Create Members Table

CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    join_date DATE,
    status ENUM('active', 'inactive') DEFAULT 'active'
);

-- Insert Members Data

INSERT INTO members (name, email, join_date, status)
VALUES
('Priyanka Tarwade', 'priyanka@gmail.com', '2026-07-01', 'active'),
('Rahul Patil', 'rahul@gmail.com', '2026-07-02', 'active'),
('Sneha Joshi', 'sneha@gmail.com', '2026-07-03', 'active'),
('Amit Sharma', 'amit@gmail.com', '2026-07-04', 'inactive'),
('Pooja Deshmukh', 'pooja@gmail.com', '2026-07-05', 'active'),
('Rohan Kulkarni', 'rohan@gmail.com', '2026-07-06', 'active'),
('Neha Jadhav', 'neha@gmail.com', '2026-07-07', 'active'),
('Kiran More', 'kiran@gmail.com', '2026-07-08', 'inactive'),
('Sakshi Pawar', 'sakshi@gmail.com', '2026-07-09', 'active'),
('Vikas Shinde', 'vikas@gmail.com', '2026-07-10', 'active');

SELECT * FROM members;

-- Create Book Issues Table

CREATE TABLE book_issues (
    issue_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    member_id INT,
    issue_date DATE,
    due_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- Insert Book Issue Data

INSERT INTO book_issues (book_id, member_id, issue_date, due_date, return_date)
VALUES
(1,1,'2026-07-15','2026-07-22','2026-07-20'),
(2,2,'2026-07-16','2026-07-23',NULL),
(3,3,'2026-07-17','2026-07-24','2026-07-23'),
(4,4,'2026-07-18','2026-07-25',NULL),
(5,5,'2026-07-19','2026-07-26','2026-07-25'),
(1,6,'2026-07-20','2026-07-27',NULL),
(2,7,'2026-07-21','2026-07-28',NULL),
(6,8,'2026-07-22','2026-07-29','2026-07-28'),
(7,9,'2026-07-23','2026-07-30',NULL),
(8,10,'2026-07-24','2026-07-31',NULL);

SELECT * FROM book_issues;

-- CRUD OPERATIONS

-- Read All Books
SELECT * FROM books;

-- Read All Members
SELECT * FROM members;

-- Read All Book Issues
SELECT * FROM book_issues;

-- UPDATE OPERATION

UPDATE books
SET available_copies = 9
WHERE book_id = 1;

SELECT * FROM books
WHERE book_id = 1;

-- DELETE OPERATION

-- Delete issue record of member_id = 10
DELETE FROM book_issues
WHERE member_id = 10;

-- Delete member record
DELETE FROM members
WHERE member_id = 10;

-- Verify deletion
SELECT *
FROM book_issues
WHERE member_id = 10;

-- REPORT QUERIES

-- Total Number of Books

SELECT COUNT(*) AS total_books
FROM books;

-- Total Available Copies

SELECT SUM(available_copies) AS total_available_books
FROM books;

-- Which Member Borrowed Which Book

SELECT
    members.name,
    books.title,
    book_issues.issue_date,
    book_issues.due_date,
    book_issues.return_date
FROM book_issues
JOIN books
ON book_issues.book_id = books.book_id
JOIN members
ON book_issues.member_id = members.member_id;

-- Overdue Books

SELECT
    members.name,
    books.title,
    book_issues.issue_date,
    book_issues.due_date
FROM book_issues
JOIN books
ON book_issues.book_id = books.book_id
JOIN members
ON book_issues.member_id = members.member_id
WHERE book_issues.return_date IS NULL
AND book_issues.due_date < CURDATE();

-- Top 5 Most Borrowed Books

SELECT
    books.title,
    COUNT(book_issues.book_id) AS total_borrowed
FROM book_issues
JOIN books
ON book_issues.book_id = books.book_id
GROUP BY books.title
ORDER BY total_borrowed DESC
LIMIT 5;

-- Active Members

SELECT *
FROM members
WHERE status = 'active';

-- Books Not Returned

SELECT
    members.name,
    books.title,
    book_issues.issue_date,
    book_issues.due_date
FROM book_issues
JOIN books
ON book_issues.book_id = books.book_id
JOIN members
ON book_issues.member_id = members.member_id
WHERE book_issues.return_date IS NULL;

-- Category-wise Books

SELECT
    category,
    COUNT(*) AS total_books
FROM books
GROUP BY category;

-- Member-wise Issued Books

SELECT
    members.name,
    COUNT(book_issues.issue_id) AS total_books_issued
FROM members
JOIN book_issues
ON members.member_id = book_issues.member_id
GROUP BY members.name
ORDER BY total_books_issued DESC;

-- ISSUE BOOK OPERATION

-- Check Book Availability Before Issue (Optional)
SELECT *
FROM books
WHERE book_id = 5
AND available_copies > 0;

-- Issue a Book
INSERT INTO book_issues (book_id, member_id, issue_date, due_date, return_date)
VALUES (5, 2, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 7 DAY), NULL);

-- Reduce Available Copies
UPDATE books
SET available_copies = available_copies - 1
WHERE book_id = 5;

-- Verify Updated Book Record
SELECT *
FROM books
WHERE book_id = 5;

-- RETURN BOOK OPERATION

-- Update Return Date
UPDATE book_issues
SET return_date = CURDATE()
WHERE book_id = 5
AND member_id = 2
AND return_date IS NULL;

-- Increase Available Copies
UPDATE books
SET available_copies = available_copies + 1
WHERE book_id = 5;

-- Verify Return Record
SELECT *
FROM book_issues
WHERE book_id = 5
AND member_id = 2;

-- Verify Available Copies
SELECT *
FROM books
WHERE book_id = 5;

