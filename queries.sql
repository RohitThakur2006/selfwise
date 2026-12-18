-- ShelfWise Community Library - Queries & Data Manipulation (Parts C & D)
PRAGMA foreign_keys = ON;

-- ============================================================================
-- PART C: Queries & Data Manipulation
-- ============================================================================

-- C1. All books in the Fiction genre, ordered by price (highest first)
SELECT book_id, title, isbn, price, total_copies
FROM Book
WHERE genre = 'Fiction'
ORDER BY price DESC;

-- C2. DISTINCT list of genres and DISTINCT list of branch cities
SELECT DISTINCT genre
FROM Book
ORDER BY genre;

SELECT DISTINCT city
FROM Branch
ORDER BY city;

-- C3. Books priced BETWEEN 300 and 800 whose title contains a given word (LIKE)
SELECT book_id, title, genre, price
FROM Book
WHERE price BETWEEN 300 AND 800
  AND title LIKE '%The%'
ORDER BY price DESC;

-- C4. Members with Membership Type IN ('Premium') whose membership ends this year
SELECT member_id, member_name, membership_type, membership_end
FROM Member
WHERE membership_type IN ('Premium')
  AND strftime('%Y', membership_end) = strftime('%Y', 'now')
ORDER BY membership_end;

-- C5. Loans that are not returned (Return Date IS NULL) and past the Due Date
SELECT loan_id, book_id, member_id, issue_date, due_date, status
FROM Loan
WHERE return_date IS NULL
  AND due_date < date('now')
ORDER BY due_date;

-- C6. UPDATE: set Status = 'Overdue' for those loans
UPDATE Loan
SET status = 'Overdue'
WHERE return_date IS NULL
  AND due_date < date('now');

-- C7. UPDATE: extend Membership End by one year for one member
UPDATE Member
SET membership_end = date(membership_end, '+1 year')
WHERE member_id = 3;

-- C8. DELETE: remove a member who has no loans
-- (The failing DELETE test for a member WITH loans is placed at the end of this script as C8b so C1-D10 all execute first.)
DELETE FROM Member
WHERE member_id = 13;

-- ============================================================================
-- PART D: SQL Functions & Joins
-- ============================================================================

-- D1. Total number of books, and number of books per genre (COUNT, GROUP BY)
SELECT COUNT(*) AS total_books
FROM Book;

SELECT genre, COUNT(*) AS book_count
FROM Book
GROUP BY genre
ORDER BY book_count DESC, genre;

-- D2. Total stock value per branch (SUM of price * total_copies)
SELECT br.branch_name,
       br.city,
       SUM(bk.price * bk.total_copies) AS total_stock_value
FROM Branch br
INNER JOIN Book bk ON bk.branch_id = br.branch_id
GROUP BY br.branch_id, br.branch_name, br.city
ORDER BY total_stock_value DESC;

-- D3. Average, cheapest and most expensive book price per genre (AVG, MIN, MAX)
SELECT genre,
       ROUND(AVG(price), 2) AS avg_price,
       MIN(price)           AS cheapest_price,
       MAX(price)           AS most_expensive_price
FROM Book
GROUP BY genre
ORDER BY avg_price DESC;

-- D4. Genres with more than 3 books (HAVING)
SELECT genre, COUNT(*) AS book_count
FROM Book
GROUP BY genre
HAVING COUNT(*) > 3;

-- D5. INNER JOIN: book title, author name and branch name for every book
SELECT bk.title, a.author_name, br.branch_name
FROM Book bk
INNER JOIN Author a  ON bk.author_id = a.author_id
INNER JOIN Branch br ON bk.branch_id = br.branch_id
ORDER BY br.branch_name, bk.title;

-- D6. INNER JOIN across three tables: member name, book title, issue date and due date for every loan
SELECT l.loan_id, m.member_name, bk.title, l.issue_date, l.due_date, l.status
FROM Loan l
INNER JOIN Member m ON l.member_id = m.member_id
INNER JOIN Book bk  ON l.book_id = bk.book_id
ORDER BY l.loan_id;

-- D7. LEFT JOIN: books that have never been borrowed
SELECT bk.book_id, bk.title, bk.isbn
FROM Book bk
LEFT JOIN Loan l ON bk.book_id = l.book_id
WHERE l.loan_id IS NULL;

-- D8. LEFT JOIN: members who have never borrowed a book
SELECT m.member_id, m.member_name, m.email
FROM Member m
LEFT JOIN Loan l ON m.member_id = l.member_id
WHERE l.loan_id IS NULL;

-- D9. Number of loans per member, highest first, showing only members with 2 or more loans
SELECT m.member_name, COUNT(l.loan_id) AS loan_count
FROM Member m
INNER JOIN Loan l ON m.member_id = l.member_id
GROUP BY m.member_id, m.member_name
HAVING COUNT(l.loan_id) >= 2
ORDER BY loan_count DESC, m.member_name;

-- D10. Fine due per overdue loan: days late * rate by membership type (CASE and julianday())
SELECT l.loan_id,
       m.member_name,
       m.membership_type,
       bk.title,
       l.due_date,
       CAST(julianday('now') - julianday(l.due_date) AS INTEGER) AS days_late,
       CASE m.membership_type
           WHEN 'Premium'  THEN 2
           WHEN 'Standard' THEN 5
           ELSE 0
       END AS rate_per_day,
       CAST(julianday('now') - julianday(l.due_date) AS INTEGER) *
       CASE m.membership_type
           WHEN 'Premium'  THEN 2
           WHEN 'Standard' THEN 5
           ELSE 0
       END AS fine_due_rs
FROM Loan l
INNER JOIN Member m ON l.member_id = m.member_id
INNER JOIN Book bk  ON l.book_id = bk.book_id
WHERE l.status = 'Overdue'
ORDER BY fine_due_rs DESC, l.loan_id;

-- C8b. Attempt DELETE on Member with existing Loans (ON DELETE RESTRICT failure proof)
DELETE FROM Member
WHERE member_id = 1;
