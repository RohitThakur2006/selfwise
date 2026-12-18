# ShelfWise Community Library – Back-Office (SQLite & Python OOP)

**GitHub Repository**: https://github.com/RohitThakur2006/selfwise *(note: repository slug is `selfwise`)*

Relational database schema, sample data, analytical SQL queries, and Python OOP domain model for **Question 2 – Database & Python Programming** of the ShelfWise Community Library Mini Project.

> **Verification Date Note**: Time-sensitive SQL queries using `date('now')` and `julianday('now')` (`C4`, `C5`, `C6`, `D10`) were executed and captured in `docs/query_outputs.txt` and `docs/screenshots/` on **`2026-12-18`**. Relative to Question 1 Salesforce CSVs, `data.sql` adjusts `The Banyan Tree Tales` (`Fiction`, `320.00`), `The Foggy Thames` (`Fiction`), and `Kabir Sharma` (`2025-12-30` to `2026-12-30`) so `HAVING COUNT(*) > 3`, `BETWEEN 300 AND 800`, and current-year expiring `Premium` queries return full coverage.

## Repository Structure

```text
.
├── .gitignore
├── README.md
├── schema.sql                        # Part B: DDL for Branch, Author, Book, Member, Loan + ALTER TABLE
├── data.sql                          # Part C: Sample dataset (3 Branches, 5 Authors, 15 Books, 20 Members, 25 Loans)
├── queries.sql                       # Parts C & D: 18 queries covering filtering, DML, aggregates, joins & fines
├── library.py                        # Part F: LibraryItem(ABC), PrintedBook, EBook, Magazine, Member + demo
└── docs/
    ├── part_a_database_concepts.md   # Part A: DBMS/RDBMS concepts, keys & cardinalities
    ├── part_b_ddl_constraints_tcl.md # Part B: Constraint errors, DROP/DELETE/TRUNCATE, DDL/DML/DQL/DCL/TCL table, GRANT/REVOKE, TCL
    ├── part_e_oop.md                 # Part E: Procedural vs OOP, Loan fine comparison, ShelfWise OOP mapping
    ├── query_outputs.txt             # Verified execution output for all Part C & D queries
    ├── python_demo_output.txt        # Verified output from running library.py
    ├── ai_usage_note.md              # AI usage disclosure
    └── screenshots/                  # Verified DB Browser & Python terminal captures (01–14)
```

## How to Run

### 1. SQLite Database (`schema.sql`, `data.sql`, `queries.sql`)

**Using the `sqlite3` CLI (or DB Browser for SQLite):**
```bash
sqlite3 shelfwise.db < schema.sql
sqlite3 shelfwise.db < data.sql
sqlite3 shelfwise.db < queries.sql
```

**Using Python 3.10+ (built-in `sqlite3`):**
```python
import sqlite3

conn = sqlite3.connect("shelfwise.db")
with open("schema.sql") as f:
    conn.executescript(f.read())
with open("data.sql") as f:
    conn.executescript(f.read())
```

### 2. Python OOP Demo (`library.py`)
Requires Python 3.10+:
```bash
python library.py
```
