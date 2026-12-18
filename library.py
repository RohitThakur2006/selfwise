"""ShelfWise Community Library - OOP Core Principles (Part F)."""

from abc import ABC, abstractmethod


class LibraryItem(ABC):
    """Abstract base class representing any lendable item in ShelfWise."""

    def __init__(self, title: str, item_id: str) -> None:
        self.title = title
        self.item_id = item_id

    @abstractmethod
    def get_loan_days(self, member_type: str) -> int:
        """Return allowed borrowing duration in days for the given member type."""

    @abstractmethod
    def calculate_fine(self, days_late: int, member_type: str) -> float:
        """Return late fine in Rs for the given overdue days and member type."""


class PrintedBook(LibraryItem):
    """Physical printed book managing private copy inventory."""

    _LOAN_DAYS = {"Standard": 14, "Premium": 21}
    _FINE_RATES = {"Standard": 5.0, "Premium": 2.0}

    def __init__(self, title: str, item_id: str, isbn: str, copies: int) -> None:
        super().__init__(title, item_id)
        if copies < 0:
            raise ValueError("Copies cannot be negative.")
        self.isbn = isbn
        self.__available_copies = copies

    def get_available_copies(self) -> int:
        """Return the current number of available copies."""
        return self.__available_copies

    def issue_copy(self) -> bool:
        """Issue one copy if available; refuse cleanly without dropping below 0."""
        if self.__available_copies <= 0:
            print(f"[REFUSED] '{self.title}' has 0 copies left. Cannot issue.")
            return False
        self.__available_copies -= 1
        print(f"[ISSUED] '{self.title}' issued. Remaining copies: {self.__available_copies}")
        return True

    def return_copy(self) -> None:
        """Return one copy back into available stock."""
        self.__available_copies += 1
        print(f"[RETURNED] '{self.title}' returned. Available copies: {self.__available_copies}")

    def get_loan_days(self, member_type: str) -> int:
        if member_type not in self._LOAN_DAYS:
            raise ValueError(f"Unsupported member type: {member_type}")
        return self._LOAN_DAYS[member_type]

    def calculate_fine(self, days_late: int, member_type: str) -> float:
        if member_type not in self._FINE_RATES:
            raise ValueError(f"Unsupported member type: {member_type}")
        if days_late <= 0:
            return 0.0
        return days_late * self._FINE_RATES[member_type]

    def __str__(self) -> str:
        return (
            f"PrintedBook(id={self.item_id}, title='{self.title}', "
            f"isbn='{self.isbn}', available_copies={self.__available_copies})"
        )


class EBook(LibraryItem):
    """Digital e-book that auto-expires with zero late fine."""

    _LOAN_DAYS = {"Standard": 14, "Premium": 21}

    def __init__(self, title: str, item_id: str, file_format: str) -> None:
        super().__init__(title, item_id)
        if file_format not in ("PDF", "EPUB"):
            raise ValueError("file_format must be 'PDF' or 'EPUB'.")
        self.file_format = file_format

    def get_loan_days(self, member_type: str) -> int:
        if member_type not in self._LOAN_DAYS:
            raise ValueError(f"Unsupported member type: {member_type}")
        return self._LOAN_DAYS[member_type]

    def calculate_fine(self, days_late: int, member_type: str) -> float:
        return 0.0

    def __str__(self) -> str:
        return (
            f"EBook(id={self.item_id}, title='{self.title}', "
            f"file_format='{self.file_format}')"
        )


class Magazine(LibraryItem):
    """Periodical magazine with fixed 7-day loan and Rs 1/day fine."""

    def __init__(self, title: str, item_id: str, issue_number: int) -> None:
        super().__init__(title, item_id)
        self.issue_number = issue_number

    def get_loan_days(self, member_type: str) -> int:
        return 7

    def calculate_fine(self, days_late: int, member_type: str) -> float:
        return float(max(0, days_late) * 1)

    def __str__(self) -> str:
        return (
            f"Magazine(id={self.item_id}, title='{self.title}', "
            f"issue_number={self.issue_number})"
        )


class Member:
    """Library member encapsulating a validated private email address."""

    def __init__(self, member_id: str, name: str, email: str, membership_type: str) -> None:
        if membership_type not in ("Standard", "Premium"):
            raise ValueError("membership_type must be 'Standard' or 'Premium'.")
        self.member_id = member_id
        self.name = name
        self.membership_type = membership_type
        self.__email = ""
        self.set_email(email)

    def get_email(self) -> str:
        """Return the member's private email address."""
        return self.__email

    def set_email(self, value: str) -> None:
        """Validate and update the member's email (must contain '@')."""
        if not isinstance(value, str) or "@" not in value:
            raise ValueError(f"Invalid email '{value}': email must contain '@'.")
        self.__email = value.strip()

    def __str__(self) -> str:
        return (
            f"Member(id={self.member_id}, name='{self.name}', "
            f"type='{self.membership_type}', email='{self.__email}')"
        )


if __name__ == "__main__":
    print("=== 1. Objects Created ===")
    printed = PrintedBook("Midnight at Victoria Station", "BK-003", "9780100000003", copies=1)
    ebook = EBook("Practical Python Patterns", "BK-005", file_format="PDF")
    magazine = Magazine("Science Today", "MG-101", issue_number=42)

    m1 = Member("MB-001", "Aarav Menon", "aarav.menon@members.shelfwise.test", "Premium")
    m2 = Member("MB-002", "Diya Nair", "diya.nair@members.shelfwise.test", "Standard")
    m3 = Member("MB-015", "Vivaan Reddy", "vivaan.reddy@members.shelfwise.test", "Standard")

    for obj in (printed, ebook, magazine, m1, m2, m3):
        print(" ", obj)

    print("\n=== 2. Encapsulation: PrintedBook issue_copy() & return_copy() ===")
    print(f"Initial available copies: {printed.get_available_copies()}")
    printed.issue_copy()   # succeeds -> 0 left
    printed.issue_copy()   # refused -> stays 0
    print(f"Available copies after refused issue: {printed.get_available_copies()}")
    printed.return_copy()  # back to 1

    print("\n=== 3. Encapsulation: Member Email Validation ===")
    print(f"Current email for {m1.name}: {m1.get_email()}")
    try:
        m1.set_email("invalid-email-without-at")
    except ValueError as err:
        print(f"[REJECTED] {err}")
    print(f"Email unchanged: {m1.get_email()}")
    m1.set_email("aarav.updated@members.shelfwise.test")
    print(f"Valid update accepted: {m1.get_email()}")

    print("\n=== 4. Polymorphism Loop (5 days late) ===")
    items: list[LibraryItem] = [printed, ebook, magazine]
    for item in items:
        std_days = item.get_loan_days("Standard")
        std_fine = item.calculate_fine(5, "Standard")
        prem_days = item.get_loan_days("Premium")
        prem_fine = item.calculate_fine(5, "Premium")
        print(
            f"  {item.__class__.__name__:<12} | '{item.title}' | "
            f"Standard: {std_days}d, Rs {std_fine:.2f} fine | "
            f"Premium: {prem_days}d, Rs {prem_fine:.2f} fine"
        )
