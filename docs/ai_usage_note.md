# AI Usage Disclosure – Question 2 (Database & Python Programming)

- **Tools Used**:
  1. **Antigravity AI coding assistant** (schema/SQL/Python drafting & HTML-to-PDF formatting).
  2. **Claude AI review pass** (post-build submission audit that caught cross-document discrepancies such as `Nikhil Bansal` vs. `Rohan Deshmukh` in Part C8, `part_b_ddl_constraints_tcl.md` screenshot alignment, missing `ROLLBACK` screenshot, `verify_part_e_f.apex` omission, and `D10` `ORDER BY` consistency).
- **Actual Prompts Used**:
  1. *"Implement Question 2 of ShelfWise_Mini_Project_Assessment.pdf using SQLite and Python 3.12: write schema.sql (PRAGMA foreign_keys = ON, constraints, ALTER TABLE), data.sql (3 branches, 5 authors, 15 books, 20 members, 25 loans), queries.sql (Parts C1–C8 and D1–D10), and library.py (Abstraction, Inheritance, Encapsulation, Polymorphism)."*
  2. *"Inspect my DB Browser screenshots and Python terminal output, check every query and constraint message for accuracy, and compile a single submission write-up PDF with a zip-ready folder."*
  3. *"Go through all review findings and fix every contradiction, missing validation/Case/ROLLBACK proof, prompt disclosure, and Part E own-words explanation."*
- **What Was Written Manually vs. Checked & Changed**:
  - **Written in Own Words**: Section 1 of `part_e_oop.md` (procedural vs. OOP explanation) was rewritten by hand without AI boilerplate.
  - **Verified & Changed**: Executed `schema.sql` and `data.sql` in SQLite (`PRAGMA foreign_keys = ON;`) and DB Browser for SQLite; verified `ALTER TABLE Book ADD COLUMN language`, all 3 constraint failures (`CHECK`, `UNIQUE`, `FOREIGN KEY`), and both `BEGIN -> ROLLBACK` (`26 -> 25` rows) and `BEGIN -> COMMIT` (`loan_id = 26, 'Issued'`); re-ran `queries.sql` (on `2026-12-18`) including the failing `DELETE FROM Member WHERE member_id = 1;` (`C8b`) and aligned `D10` sorting; executed `library.py` in Python 3.12; and captured DB Browser and terminal verification proofs (`01`–`14`, including `05b`).
