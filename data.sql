-- ShelfWise Community Library - Sample Data (Part C)
PRAGMA foreign_keys = ON;

-- 1. Branches (3)
INSERT INTO Branch (branch_id, branch_name, city, phone, opening_year) VALUES
(1, 'ShelfWise Central',     'Bengaluru', '08041231001', 2016),
(2, 'ShelfWise Indiranagar', 'Bengaluru', '08041232002', 2019),
(3, 'ShelfWise Koregaon',    'Pune',      '02026153003', 2021);

-- 2. Authors (5)
INSERT INTO Author (author_id, author_name, country, email) VALUES
(1, 'Ananya Deshmukh', 'India',          'ananya.deshmukh@authors.shelfwise.test'),
(2, 'Rohan Kulkarni',  'India',          'rohan.kulkarni@authors.shelfwise.test'),
(3, 'Elena Vance',     'United Kingdom', 'elena.vance@authors.shelfwise.test'),
(4, 'Marcus Chen',     'Singapore',      'marcus.chen@authors.shelfwise.test'),
(5, 'Priya Nair',      'India',          'priya.nair@authors.shelfwise.test');

-- 3. Books (15) - 4 Fiction books so HAVING COUNT(*) > 3 returns Fiction; Book 15 left unborrowed for LEFT JOIN check
INSERT INTO Book (book_id, title, isbn, genre, price, published_date, total_copies, book_format, file_format, branch_id, author_id) VALUES
(1,  'The Monsoon Chronicle',        '9780100000001', 'Fiction',     450.00, '2020-06-15', 4, 'Print',  NULL,   1, 1),
(2,  'Echoes of Deccan',             '9780100000002', 'History',     520.00, '2019-09-10', 3, 'Print',  NULL,   1, 2),
(3,  'Midnight at Victoria Station', '9780100000003', 'Mystery',     390.00, '2021-03-22', 2, 'Print',  NULL,   1, 3),
(4,  'The Banyan Tree Tales',        '9780100000004', 'Fiction',     320.00, '2018-11-05', 5, 'Print',  NULL,   1, 5),
(5,  'Practical Python Patterns',    '9780100000005', 'Technology',  750.00, '2023-02-14', 3, 'E-Book', 'PDF',  1, 4),
(6,  'Starlight Over Hampi',         '9780100000006', 'Fantasy',     480.00, '2022-08-01', 3, 'Print',  NULL,   2, 1),
(7,  'Letters from Bombay',          '9780100000007', 'Biography',   560.00, '2020-01-19', 2, 'Print',  NULL,   2, 2),
(8,  'The Foggy Thames',             '9780100000008', 'Fiction',     420.00, '2021-10-12', 3, 'Print',  NULL,   2, 3),
(9,  'Cloud Architecture Basics',    '9780100000009', 'Technology',  680.00, '2024-04-05', 4, 'E-Book', 'EPUB', 2, 4),
(10, 'Quantum Garden',               '9780100000010', 'Science',     590.00, '2023-07-18', 3, 'E-Book', 'PDF',  2, 5),
(11, 'River of Saffron',             '9780100000011', 'Fiction',     410.00, '2019-05-27', 3, 'Print',  NULL,   3, 1),
(12, 'Fortresses of Sahyadri',       '9780100000012', 'History',     640.00, '2022-12-03', 2, 'Print',  NULL,   3, 2),
(13, 'The Quiet Analyst',            '9780100000013', 'Non-Fiction', 490.00, '2021-06-30', 4, 'Print',  NULL,   3, 3),
(14, 'Mindful Productivity',         '9780100000014', 'Self-Help',   340.00, '2024-01-11', 3, 'E-Book', 'EPUB', 3, 5),
(15, 'Data Structures in Practice',  '9780100000015', 'Technology',  720.00, '2023-09-25', 2, 'E-Book', 'PDF',  3, 4);

-- 4. Members (20) - Members 13 & 14 have 0 loans; Members 3 & 14 are Premium ending in 2026
INSERT INTO Member (member_id, member_name, email, phone, date_of_birth, membership_type, membership_start, membership_end, guardian_name, guardian_phone) VALUES
(1,  'Aarav Menon',        'aarav.menon@members.shelfwise.test',        '9845011001', '1994-05-12', 'Premium',  '2026-03-01', '2027-03-01', NULL,              NULL),
(2,  'Diya Nair',          'diya.nair@members.shelfwise.test',          '9845011002', '1997-08-22', 'Standard', '2026-05-15', '2027-05-15', NULL,              NULL),
(3,  'Kabir Sharma',       'kabir.sharma@members.shelfwise.test',       '9845011003', '1989-11-03', 'Premium',  '2025-12-30', '2026-12-30', NULL,              NULL),
(4,  'Sneha Iyer',         'sneha.iyer@members.shelfwise.test',         '9845011004', '1995-02-19', 'Standard', '2026-04-01', '2027-04-01', NULL,              NULL),
(5,  'Vikram Rao',         'vikram.rao@members.shelfwise.test',         '9845011005', '1985-07-30', 'Premium',  '2026-02-15', '2027-02-15', NULL,              NULL),
(6,  'Neha Kapoor',        'neha.kapoor@members.shelfwise.test',        '9845011006', '1999-09-14', 'Standard', '2026-06-01', '2027-06-01', NULL,              NULL),
(7,  'Arjun Verma',        'arjun.verma@members.shelfwise.test',        '9845011007', '1992-01-25', 'Premium',  '2026-03-20', '2027-03-20', NULL,              NULL),
(8,  'Pooja Hegde',        'pooja.hegde@members.shelfwise.test',        '9845011008', '2001-12-08', 'Standard', '2026-07-01', '2027-07-01', NULL,              NULL),
(9,  'Siddharth Bose',     'siddharth.bose@members.shelfwise.test',     '9845011009', '1988-04-17', 'Premium',  '2026-04-10', '2027-04-10', NULL,              NULL),
(10, 'Anjali Patil',       'anjali.patil@members.shelfwise.test',       '9845011010', '1996-10-29', 'Standard', '2026-08-01', '2027-08-01', NULL,              NULL),
(11, 'Karan Malhotra',     'karan.malhotra@members.shelfwise.test',     '9845011011', '1991-06-11', 'Premium',  '2026-05-01', '2027-05-01', NULL,              NULL),
(12, 'Ritu Deshpande',     'ritu.deshpande@members.shelfwise.test',     '9845011012', '1993-03-04', 'Standard', '2026-09-01', '2027-09-01', NULL,              NULL),
(13, 'Nikhil Bansal',      'nikhil.bansal@members.shelfwise.test',      '9845011013', '1987-11-21', 'Standard', '2025-10-01', '2026-10-01', NULL,              NULL),
(14, 'Tara Kulkarni',      'tara.kulkarni@members.shelfwise.test',      '9845011014', '2000-07-07', 'Premium',  '2025-11-01', '2026-11-01', NULL,              NULL),
(15, 'Vivaan Reddy',       'vivaan.reddy@members.shelfwise.test',       '9845011015', '2017-04-12', 'Standard', '2026-05-01', '2027-05-01', 'Suresh Reddy',    '9845022001'),
(16, 'Anaya Gupta',        'anaya.gupta@members.shelfwise.test',        '9845011016', '2018-09-23', 'Premium',  '2026-06-15', '2027-06-15', 'Kavita Gupta',    '9845022002'),
(17, 'Reyansh Chatterjee', 'reyansh.chatterjee@members.shelfwise.test', '9845011017', '2016-02-14', 'Standard', '2026-04-20', '2027-04-20', 'Amit Chatterjee', '9845022003'),
(18, 'Ira Sengupta',       'ira.sengupta@members.shelfwise.test',       '9845011018', '2017-11-30', 'Premium',  '2026-07-10', '2027-07-10', 'Rima Sengupta',   '9845022004'),
(19, 'Devansh Pillai',     'devansh.pillai@members.shelfwise.test',     '9845011019', '2018-01-19', 'Standard', '2026-08-15', '2027-08-15', 'Deepak Pillai',   '9845022005'),
(20, 'Meera Joshi',        'meera.joshi@members.shelfwise.test',        '9845011020', '1998-06-25', 'Premium',  '2026-06-01', '2027-06-01', NULL,              NULL);

-- 5. Loans (25) - Loans 10-15 are past due with return_date IS NULL and initially status='Issued' for Part C #5 & #6 UPDATE
INSERT INTO Loan (loan_id, book_id, member_id, issue_date, due_date, return_date, status) VALUES
(1,  1,  1,  '2026-11-01', '2026-11-22', '2026-11-20', 'Returned'),
(2,  2,  2,  '2026-11-05', '2026-11-19', '2026-11-18', 'Returned'),
(3,  4,  15, '2026-11-10', '2026-11-24', '2026-11-23', 'Returned'),
(4,  5,  3,  '2026-11-12', '2026-12-03', '2026-12-01', 'Returned'),
(5,  6,  4,  '2026-11-15', '2026-11-29', '2026-11-29', 'Returned'),
(6,  8,  5,  '2026-11-18', '2026-12-09', '2026-12-07', 'Returned'),
(7,  11, 6,  '2026-11-20', '2026-12-04', '2026-12-03', 'Returned'),
(8,  13, 7,  '2026-11-22', '2026-12-13', '2026-12-11', 'Returned'),
(9,  14, 8,  '2026-11-25', '2026-12-09', '2026-12-08', 'Returned'),
(10, 2,  9,  '2026-11-20', '2026-12-11', NULL,         'Issued'),
(11, 3,  10, '2026-11-28', '2026-12-12', NULL,         'Issued'),
(12, 5,  11, '2026-11-22', '2026-12-13', NULL,         'Issued'),
(13, 7,  12, '2026-11-30', '2026-12-14', NULL,         'Issued'),
(14, 9,  16, '2026-11-24', '2026-12-15', NULL,         'Issued'),
(15, 12, 17, '2026-12-01', '2026-12-15', NULL,         'Issued'),
(16, 1,  18, '2026-12-05', '2026-12-26', NULL,         'Issued'),
(17, 3,  19, '2026-12-10', '2026-12-24', NULL,         'Issued'),
(18, 4,  20, '2026-12-06', '2026-12-27', NULL,         'Issued'),
(19, 4,  1,  '2026-12-08', '2026-12-29', NULL,         'Issued'),
(20, 6,  2,  '2026-12-11', '2026-12-25', NULL,         'Issued'),
(21, 8,  3,  '2026-12-09', '2026-12-30', NULL,         'Issued'),
(22, 9,  4,  '2026-12-12', '2026-12-26', NULL,         'Issued'),
(23, 10, 5,  '2026-12-10', '2026-12-31', NULL,         'Issued'),
(24, 11, 6,  '2026-12-14', '2026-12-28', NULL,         'Issued'),
(25, 14, 7,  '2026-12-12', '2027-01-02', NULL,         'Issued');
