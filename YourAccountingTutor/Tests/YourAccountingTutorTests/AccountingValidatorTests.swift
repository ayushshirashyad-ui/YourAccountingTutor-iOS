import XCTest
@testable import YourAccountingTutor

final class AccountingValidatorTests: XCTestCase {
    func testBalancedEntryReturnsTrue() {
        let entry = JournalEntryData(lines: [
            JournalEntryLine(account: "Cash", debit: 5000, credit: 0),
            JournalEntryLine(account: "Common Stock", debit: 0, credit: 5000)
        ])
        XCTAssertEqual(AccountingValidator.totalDebits(in: entry), 5000, accuracy: 0.01)
        XCTAssertEqual(AccountingValidator.totalCredits(in: entry), 5000, accuracy: 0.01)
        XCTAssertTrue(AccountingValidator.isBalanced(entry))
    }

    func testCompoundBalancedEntryReturnsTrue() {
        let entry = JournalEntryData(lines: [
            JournalEntryLine(account: "Equipment", debit: 10000, credit: 0),
            JournalEntryLine(account: "Cash", debit: 0, credit: 3000),
            JournalEntryLine(account: "Notes Payable", debit: 0, credit: 7000)
        ])
        XCTAssertTrue(AccountingValidator.isBalanced(entry))
    }

    func testUnbalancedEntryReturnsFalse() {
        let entry = JournalEntryData(lines: [
            JournalEntryLine(account: "Supplies", debit: 1200, credit: 0),
            JournalEntryLine(account: "Cash", debit: 0, credit: 1000)
        ])
        XCTAssertFalse(AccountingValidator.isBalanced(entry))
    }

    func testEmptyEntryReturnsFalse() {
        let entry = JournalEntryData(lines: [])
        XCTAssertFalse(AccountingValidator.isBalanced(entry))
    }
}
