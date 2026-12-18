# Part A – Database Fundamentals & Concepts

## 1. Core Terminology

- **Database**: An organized, persistent collection of structured data stored electronically so it can be queried, updated, and managed efficiently (e.g., ShelfWise's branches, authors, books, members, and loans).
- **DBMS vs. RDBMS**:
  - A **DBMS (Database Management System)** is software that stores, retrieves, and manages data (which may be file-based, hierarchical, key-value, or document-oriented) without necessarily enforcing relational links between tables.
  - An **RDBMS (Relational Database Management System)** (such as SQLite or PostgreSQL) stores data strictly in normalized tables linked by **Primary Keys** and **Foreign Keys**, enforcing referential integrity and ACID transactions via SQL.
- **Table**: A structured set of data organized into rows and columns representing one entity type (e.g., `Book`, `Member`).
- **Row (Record / Tuple)**: A single horizontal entry in a table representing one specific instance of the entity (e.g., one Book copy title or one Member).
- **Column (Field / Attribute)**: A vertical attribute in a table with a defined data type and constraints (e.g., `isbn`, `price`, `membership_type`).

---

## 2. Keys in the ShelfWise Tables

| Table | Primary Key | Foreign Keys | Unique Keys | Candidate Keys |
|---|---|---|---|---|
| **Branch** | `branch_id` | *(none)* | `branch_name` | `branch_id`, `branch_name` |
| **Author** | `author_id` | *(none)* | *(none)* | `author_id` |
| **Book** | `book_id` | `branch_id` → `Branch(branch_id)`<br>`author_id` → `Author(author_id)` | `isbn` | `book_id`, `isbn` |
| **Member** | `member_id` | *(none)* | `email` | `member_id`, `email` |
| **Loan** | `loan_id` | `book_id` → `Book(book_id)`<br>`member_id` → `Member(member_id)` | *(none)* | `loan_id` |

---

## 3. Relationship Cardinalities & How `Loan` Handles Many-to-Many

- **`Branch` ↔ `Book` (`1:M` — One-to-Many)**: One Branch holds many Books, and each Book belongs to exactly one Branch (`Book.branch_id` is `NOT NULL`).
- **`Author` ↔ `Book` (`1:M` — One-to-Many)**: One Author can write many Books, and each Book has one main Author (`Book.author_id`).
- **`Member` ↔ `Book` (`M:N` — Many-to-Many, resolved via `Loan`)**:
  - A Member can borrow many Books over time, and a Book can be borrowed by many Members over time.
  - Relational databases cannot store a direct M:N link inside a single column without duplicating rows or losing transaction history.
  - The **`Loan` junction (bridge) table** decomposes the M:N relationship into two **1:M** relationships (`Member 1:M Loan` and `Book 1:M Loan`) and stores per-borrowing attributes (`issue_date`, `due_date`, `return_date`, `status`).
