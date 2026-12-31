import Foundation

enum AccountingValidator {
    static let tolerance: Double = 0.01

    static func totalDebits(in entry: JournalEntryData) -> Double {
        entry.lines.reduce(0) { $0 + $1.debit }
    }

    static func totalCredits(in entry: JournalEntryData) -> Double {
        entry.lines.reduce(0) { $0 + $1.credit }
    }

    static func isBalanced(_ entry: JournalEntryData) -> Bool {
        let debits = totalDebits(in: entry)
        let credits = totalCredits(in: entry)
        return debits > 0 && abs(debits - credits) <= tolerance
    }
}
