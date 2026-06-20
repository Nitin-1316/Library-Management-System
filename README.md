 Library Management System (SQL Project)

 Project Overview:

Library Management System ek SQL-based project hai jo library me books, students aur issued books ko manage karne ke liye banaya gaya hai.

Features:

* Add new books
* Store student details
* Issue books to students
* Track issued and returned books
* Search available books
* View issued book records

 Database Structure:

Books Table:

Stores book information:

* BookID
* Title
* Author
* Category
* Quantity

Students Table:

Stores student information:

* StudentID
* StudentName
* Course
* Phone

IssueBooks Table:

Stores issued book records:

* IssueID
* BookID
* StudentID
* IssueDate
* ReturnDate

 Technologies Used:

* MySQL
* SQL

SQL Concepts Used:

* CREATE DATABASE
* CREATE TABLE
* PRIMARY KEY
* FOREIGN KEY
* INSERT
* SELECT
* JOIN
* WHERE Clause

 Sample Queries:

#View All Books

```sql
SELECT * FROM Books;
```

# View All Students

```sql
SELECT * FROM Students;
```

# View Issued Books

```sql
SELECT s.StudentName, b.Title, i.IssueDate, i.ReturnDate
FROM IssueBooks i
JOIN Students s ON i.StudentID = s.StudentID
JOIN Books b ON i.BookID = b.BookID;
```

#Author

Nitin

