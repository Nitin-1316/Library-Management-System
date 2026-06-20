CREATE DATABASE LibraryDB;
USE LibraryDB;
CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT
);
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Course VARCHAR(50),
    Phone VARCHAR(15)
);
CREATE TABLE IssueBooks (
    IssueID INT PRIMARY KEY,
    BookID INT,
    StudentID INT,
    IssueDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);
INSERT INTO Books
VALUES
(101,'Python Basics','Amit Kumar','Programming',10),
(102,'SQL Guide','Ravi Sharma','Database',8),
(103,'Java Fundamentals','Neha Gupta','Programming',5);

INSERT INTO Students
VALUES
(1,'Nitin','MCA','9876543210'),
(2,'Rahul','BCA','9876543211'),
(3,'Priya','MCA','9876543212');

INSERT INTO IssueBooks
VALUES
(1001,101,1,'2026-06-15','2026-06-30'),
(1002,102,2,'2026-06-18','2026-07-02');
SELECT * FROM Books;
SELECT * FROM Students;
#Issued Books Details
SELECT s.StudentName, b.Title, i.IssueDate, i.ReturnDate
FROM IssueBooks i
JOIN Students s ON i.StudentID = s.StudentID
JOIN Books b ON i.BookID = b.BookID;
#Available Books
SELECT Title, Quantity
FROM Books
WHERE Quantity > 0;
