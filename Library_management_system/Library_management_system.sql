CREATE DATABASE library_management;

USE library_management;
USE library_management;

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(100) NOT NULL,
    author_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    available_copies INT
);
CREATE TABLE Members (
member_id INT PRIMARY KEY AUTO_INCREMENT,
member_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
phone VARCHAR(15),
join_date date
);
CREATE TABLE Issue_Records (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    issue_date DATE NOT NULL,
    return_date DATE,
    status VARCHAR(20),

    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);
INSERT INTO Books
(book_name, author_name, category, price, available_copies)
VALUES
('Java Programming', 'James Gosling', 'Programming', 550.00, 5),
('SQL Fundamentals', 'John Smith', 'Database', 400.00, 4),
('Python Basics', 'Mark Lutz', 'Programming', 600.00, 3),
('Database System Concepts', 'Abraham Silberschatz', 'Database', 750.00, 2),
('Clean Code', 'Robert C. Martin', 'Software', 650.00, 6);
SELECT * FROM Books;
INSERT INTO Members
(member_name, email, phone, join_date)
VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876543210', '2026-01-10'),
('Priya Verma', 'priya@gmail.com', '9876543211', '2026-02-15'),
('Amit Patel', 'amit@gmail.com', '9876543212', '2026-03-05'),
('Neha Singh', 'neha@gmail.com', '9876543213', '2026-04-20'),
('Rohit Jain', 'rohit@gmail.com', '9876543214', '2026-05-12');
SELECT * FROM Members;
INSERT INTO Issue_Records
(book_id, member_id, issue_date, return_date, status)
VALUES
(1, 1, '2026-11-20', '2026-11-25', 'Returned'),
(2, 2, '2026-11-21', NULL, 'Issued'),
(3, 3, '2026-11-22', '2026-11-26', 'Returned'),
(4, 4, '2026-11-23', NULL, 'Issued'),
(5, 5, '2026-11-24', NULL, 'Issued');
SELECT * FROM Issue_Records;
SELECT
    Members.member_name,
    Books.book_name,
    Issue_Records.issue_date,
    Issue_Records.status
FROM Issue_Records
INNER JOIN Books
    ON Issue_Records.book_id = Books.book_id
INNER JOIN Members
    ON Issue_Records.member_id = Members.member_id;
    SELECT
    Members.member_id,
    Members.member_name,
    Books.book_name,
    Issue_Records.status
FROM Members
LEFT JOIN Issue_Records
    ON Members.member_id = Issue_Records.member_id
LEFT JOIN Books
    ON Issue_Records.book_id = Books.book_id;
    SELECT
    Books.book_name,
    COUNT(Issue_Records.issue_id) AS total_issues
FROM Books
LEFT JOIN Issue_Records
    ON Books.book_id = Issue_Records.book_id
GROUP BY Books.book_id, Books.book_name;
SELECT
    Books.book_name,
    COUNT(Issue_Records.issue_id) AS total_issues
FROM Books
LEFT JOIN Issue_Records
    ON Books.book_id = Issue_Records.book_id
GROUP BY Books.book_id, Books.book_name
HAVING COUNT(Issue_Records.issue_id) > 1;
SELECT
    Members.member_name,
    Books.book_name,
    Issue_Records.status,
    CASE
        WHEN Issue_Records.status = 'Returned'
            THEN 'Book Returned Successfully'
        WHEN Issue_Records.status = 'Issued'
            THEN 'Waiting for Return'
        ELSE 'Unknown Status'
    END AS status_message
FROM Issue_Records
INNER JOIN Books
    ON Issue_Records.book_id = Books.book_id
INNER JOIN Members
    ON Issue_Records.member_id = Members.member_id;
    CREATE VIEW Library_Issue_View AS
SELECT
    Members.member_name,
    Members.email,
    Books.book_name,
    Books.author_name,
    Issue_Records.issue_date,
    Issue_Records.return_date,
    Issue_Records.status
FROM Issue_Records
INNER JOIN Members
    ON Issue_Records.member_id = Members.member_id
INNER JOIN Books
    ON Issue_Records.book_id = Books.book_id;
    SELECT * FROM Library_Issue_View;
    SELECT
    book_name,
    author_name,
    price
FROM Books
WHERE price > (
    SELECT AVG(price)
    FROM Books
);
SELECT
    COUNT(*) AS total_books,
    SUM(available_copies) AS total_copies,
    AVG(price) AS average_price,
    MAX(price) AS highest_price,
    MIN(price) AS lowest_price
FROM Books;
ALTER TABLE Books
ADD CONSTRAINT chk_available_copies
CHECK (available_copies >= 0);
ALTER TABLE Issue_Records
ADD CONSTRAINT chk_issue_status
CHECK (status IN ('Issued', 'Returned'));
SELECT *
FROM Issue_Records
WHERE return_date IS NOT NULL
AND return_date < issue_date;
SHOW TABLES;
SHOW FULL TABLES
WHERE Table_type = 'VIEW';
SELECT COUNT(*) FROM Books;
SELECT COUNT(*) FROM Members;
SELECT COUNT(*) FROM Issue_Records;
SELECT * FROM Library_Issue_View;