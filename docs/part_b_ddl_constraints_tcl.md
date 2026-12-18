# Part B – DDL, Constraints & SQL Command Types

## 1. Foreign Keys & 3 Constraint Failure Proofs

With `PRAGMA foreign_keys = ON;` enabled in SQLite, all three intentional constraint violations failed immediately:

1. **`CHECK` constraint failure (`price > 0`)**:
   ```sql
   INSERT INTO Book (title, isbn, genre, price, total_copies, branch_id, author_id)
   VALUES ('Bad Price', '9780100000099', 'Fiction', -50, 2, 1, 1);
   ```
   - **SQLite Error**: `IntegrityError: CHECK constraint failed: price > 0`

2. **`UNIQUE` constraint failure (`Member.email`)** (duplicate of `aarav.menon@members.shelfwise.test` already loaded as `member_id = 1` in `data.sql`):
   ```sql
   INSERT INTO Member (member_name, email, date_of_birth, membership_type, membership_start, membership_end)
   VALUES ('Dup', 'aarav.menon@members.shelfwise.test', '1995-01-01', 'Standard', '2026-01-01', '2027-01-01');
   ```
   - **SQLite Error**: `IntegrityError: UNIQUE constraint failed: Member.email`

3. **`FOREIGN KEY` constraint failure (`branch_id = 999` does not exist)**:
   ```sql
   INSERT INTO Book (title, isbn, genre, price, total_copies, branch_id, author_id)
   VALUES ('Bad Branch', '9780100000098', 'Fiction', 300, 1, 999, 1);
   ```
   - **SQLite Error**: `IntegrityError: FOREIGN KEY constraint failed`

---

## 2. `ALTER TABLE` & `DROP` vs. `DELETE` vs. `TRUNCATE`

- **`ALTER TABLE` used in `schema.sql`**:
  ```sql
  ALTER TABLE Book ADD COLUMN language TEXT NOT NULL DEFAULT 'English';
  ```
- **Comparison (`DROP` vs. `DELETE` vs. `TRUNCATE`)**:
  - **`DROP TABLE`**: Permanently removes both the table structure (DDL metadata, indexes, constraints) and all data from the database. Cannot be rolled back in many engines once committed.
  - **`DELETE FROM table WHERE ...`**: A DML operation that removes matching rows one by one (or all rows if `WHERE` is omitted), firing foreign-key checks/triggers and supporting `ROLLBACK` inside a transaction.
  - **`TRUNCATE TABLE`**: In server RDBMSs (PostgreSQL, MySQL, SQL Server), `TRUNCATE` is a fast DDL/storage-level deallocation that empties all rows and resets identity counters without row-by-row logging. **SQLite does not have a `TRUNCATE` keyword**; instead, SQLite optimizes `DELETE FROM table;` without a `WHERE` clause (and resetting `sqlite_sequence` if needed).

---

## 3. SQL Command Classification Table

| Statement / Command Used | Category | Purpose in ShelfWise |
|---|---|---|
| `CREATE TABLE ...` | **DDL** (Data Definition Language) | Defines `Branch`, `Author`, `Book`, `Member`, and `Loan` tables and constraints. |
| `DROP TABLE IF EXISTS ...` | **DDL** | Cleans up existing tables before recreating schema. |
| `ALTER TABLE Book ADD COLUMN ...` | **DDL** | Adds the `language` column to `Book`. |
| `INSERT INTO ...` | **DML** (Data Manipulation Language) | Loads branches, authors, books, members, and loans. |
| `UPDATE Loan SET status = 'Overdue' ...` | **DML** | Marks unreturned past-due loans as `Overdue`. |
| `UPDATE Member SET membership_end = ...` | **DML** | Extends a member's expiration date by one year. |
| `DELETE FROM Member WHERE ...` | **DML** | Removes a member with no loans. |
| `SELECT ... FROM ... JOIN ... GROUP BY ...` | **DQL** (Data Query Language) | Retrieves filtered books, members, stock values, and overdue fines. |
| `GRANT SELECT ON Book TO volunteer_user;` | **DCL** (Data Control Language) | Grants read-only access on `Book` in server RDBMSs. |
| `REVOKE SELECT ON Book FROM volunteer_user;` | **DCL** | Revokes read-only access on `Book` in server RDBMSs. |
| `BEGIN;` / `ROLLBACK;` / `COMMIT;` | **TCL** (Transaction Control Language) | Groups DML changes into atomic all-or-nothing transactions. |

*(Note: `PRAGMA foreign_keys = ON;` is a SQLite-specific configuration pragma.)*

---

## 4. Server RDBMS `GRANT` / `REVOKE` Example (DCL)

SQLite uses OS file permissions and has no built-in user accounts. In a server database such as PostgreSQL or MySQL, read-only access on `Book` for a `volunteer_user` is managed with:

```sql
-- Grant read-only SELECT permission on Book
GRANT SELECT ON Book TO volunteer_user;

-- Revoke the permission when no longer needed
REVOKE SELECT ON Book FROM volunteer_user;
```

---

## 5. Transaction Demo (`ROLLBACK` vs. `COMMIT`)

Verified on `shelfwise.db` loaded with the 25 initial Loans from `data.sql` (`PRAGMA foreign_keys = ON;`):

```sql
-- 1. Insert inside transaction and ROLLBACK
BEGIN;
INSERT INTO Loan (book_id, member_id, issue_date, due_date)
VALUES (1, 1, '2026-12-10', '2026-12-31');
SELECT COUNT(*) FROM Loan;   -- 26 inside uncommitted transaction
ROLLBACK;
SELECT COUNT(*) FROM Loan;   -- 25 after ROLLBACK (inserted row is gone)

-- 2. Repeat and COMMIT
BEGIN;
INSERT INTO Loan (book_id, member_id, issue_date, due_date)
VALUES (1, 1, '2026-12-10', '2026-12-31');
COMMIT;
SELECT loan_id, status FROM Loan ORDER BY loan_id DESC LIMIT 1;
-- Returns: loan_id = 26, status = 'Issued' (26 rows persisted)
```
