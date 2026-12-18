# Part E – Introduction to OOP

## 1. Procedural vs. Object-Oriented Programming *(In My Own Words)*

- In **procedural programming**, data and functions live separately. You keep values in plain variables, lists, or dictionaries and pass them from one function to the next like steps on an assembly line (for instance, passing `days_late` and `member_type` into a standalone `calculate_late_fine()` function). As a program grows, multiple functions end up inspecting the same dictionaries and repeating `if/elif` checks.
- In **object-oriented programming (OOP)**, each real-world thing becomes a self-contained object built from a class blueprint. A `Loan` or `PrintedBook` object holds its own data (like `__available_copies` or `member_type`) alongside the methods that act on that data (`issue_copy()`, `calculate_fine()`). That lets us protect internal fields from invalid edits (encapsulation), reuse shared attributes in child classes (inheritance), and loop over different item types with one uniform method call (polymorphism).

---

## 2. Procedural vs. OOP Version of "Calculate a Late Fine"

### Version 1: Procedural (Plain Function)
```python
def calculate_late_fine(days_late: int, member_type: str) -> float:
    if days_late <= 0:
        return 0.0
    if member_type == "Standard":
        return days_late * 5.0
    elif member_type == "Premium":
        return days_late * 2.0
    raise ValueError(f"Unknown member type: {member_type}")

print("Procedural fine (Standard, 5d):", calculate_late_fine(5, "Standard"))
```

### Version 2: Object-Oriented (`Loan` Class)
```python
class Loan:
    FINE_RATES = {"Standard": 5.0, "Premium": 2.0}

    def __init__(self, loan_id: str, member_type: str, days_late: int) -> None:
        self.loan_id = loan_id
        self.member_type = member_type
        self.days_late = days_late

    def calculate_late_fine(self) -> float:
        if self.days_late <= 0:
            return 0.0
        rate = self.FINE_RATES.get(self.member_type)
        if rate is None:
            raise ValueError(f"Unknown member type: {self.member_type}")
        return self.days_late * rate

loan = Loan("LN-0011", "Standard", 5)
print("OOP Loan fine:", loan.calculate_late_fine())
```

### Which Is Easier to Extend When a New Member Type Is Added?
The **OOP (`Loan` / `Member` class)** approach is easier to extend. In procedural code, every separate function (`calculate_fine`, `get_loan_days`, `check_borrowing_limit`) typically repeats `if/elif` chains across the codebase, so adding a `"Student"` or `"Senior"` tier risks missing one branch. In OOP, tier rules live in one class mapping (or subclass override on `Member` / `LibraryItem`), keeping validation, loan duration, and fine calculation encapsulated in a single place.

---

## 3. Mapping ShelfWise to OOP & 3 `Member` Objects

| Real-World Entity | Class | Key Attributes | Key Methods |
|---|---|---|---|
| Library Branch | `Branch` | `branch_id`, `name`, `city`, `phone` | `add_book()`, `get_total_titles()` |
| Book Author | `Author` | `author_id`, `name`, `country`, `email` | `get_bibliography()` |
| Library Item / Book | `LibraryItem` / `PrintedBook` / `EBook` | `item_id`, `title`, `isbn`, `__available_copies` | `issue_copy()`, `return_copy()`, `get_loan_days()`, `calculate_fine()` |
| Library Member | `Member` | `member_id`, `name`, `__email`, `membership_type` | `get_email()`, `set_email()`, `is_active()` |
| Book Borrowing | `Loan` | `loan_id`, `book`, `member`, `issue_date`, `due_date`, `status` | `mark_returned()`, `days_overdue()`, `calculate_late_fine()` |

### Creating and Printing 3 `Member` Objects (using `Member` from `library.py`)
```python
from library import Member

m1 = Member("MB-001", "Aarav Menon", "aarav.menon@members.shelfwise.test", "Premium")
m2 = Member("MB-002", "Diya Nair", "diya.nair@members.shelfwise.test", "Standard")
m3 = Member("MB-015", "Vivaan Reddy", "vivaan.reddy@members.shelfwise.test", "Standard")

for member in (m1, m2, m3):
    print(member)
```

Observed output:
```text
Member(id=MB-001, name='Aarav Menon', type='Premium', email='aarav.menon@members.shelfwise.test')
Member(id=MB-002, name='Diya Nair', type='Standard', email='diya.nair@members.shelfwise.test')
Member(id=MB-015, name='Vivaan Reddy', type='Standard', email='vivaan.reddy@members.shelfwise.test')
```
