-- ShelfWise Community Library - SQLite Database Schema (Part B)
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS Loan;
DROP TABLE IF EXISTS Book;
DROP TABLE IF EXISTS Member;
DROP TABLE IF EXISTS Author;
DROP TABLE IF EXISTS Branch;

CREATE TABLE Branch (
    branch_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    branch_name  TEXT    NOT NULL UNIQUE,
    city         TEXT    NOT NULL,
    phone        TEXT,
    opening_year INTEGER CHECK (opening_year >= 1900 AND opening_year <= 2100)
);

CREATE TABLE Author (
    author_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    author_name  TEXT    NOT NULL,
    country      TEXT,
    email        TEXT
);

CREATE TABLE Book (
    book_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    title          TEXT    NOT NULL,
    isbn           TEXT    NOT NULL UNIQUE CHECK (length(isbn) = 13 AND isbn NOT GLOB '*[^0-9]*'),
    genre          TEXT    NOT NULL,
    price          REAL    NOT NULL CHECK (price > 0),
    published_date TEXT,
    total_copies   INTEGER NOT NULL CHECK (total_copies >= 1),
    book_format    TEXT    NOT NULL DEFAULT 'Print' CHECK (book_format IN ('Print', 'E-Book')),
    file_format    TEXT    CHECK (file_format IS NULL OR file_format IN ('PDF', 'EPUB')),
    branch_id      INTEGER NOT NULL,
    author_id      INTEGER,
    FOREIGN KEY (branch_id) REFERENCES Branch(branch_id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES Author(author_id) ON DELETE SET NULL
);

CREATE TABLE Member (
    member_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    member_name      TEXT NOT NULL,
    email            TEXT NOT NULL UNIQUE,
    phone            TEXT,
    date_of_birth    TEXT NOT NULL,
    membership_type  TEXT NOT NULL CHECK (membership_type IN ('Standard', 'Premium')),
    membership_start TEXT NOT NULL,
    membership_end   TEXT NOT NULL,
    guardian_name    TEXT,
    guardian_phone   TEXT
);

CREATE TABLE Loan (
    loan_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    book_id     INTEGER NOT NULL,
    member_id   INTEGER NOT NULL,
    issue_date  TEXT    NOT NULL,
    due_date    TEXT    NOT NULL,
    return_date TEXT,
    status      TEXT    NOT NULL DEFAULT 'Issued' CHECK (status IN ('Issued', 'Returned', 'Overdue')),
    FOREIGN KEY (book_id)   REFERENCES Book(book_id)     ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES Member(member_id) ON DELETE RESTRICT
);

-- Part B: ALTER TABLE to add one column
ALTER TABLE Book ADD COLUMN language TEXT NOT NULL DEFAULT 'English';
