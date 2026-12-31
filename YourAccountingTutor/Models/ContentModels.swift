import Foundation

// MARK: - Drop-In ChapterDocument Schema

struct ChapterDocument: Codable, Identifiable, Hashable, Sendable {
    let id: String
    let chapterNumber: Int
    let title: String
    let subtitle: String?
    let lessons: [LessonItem]
    let flashcards: [FlashcardItem]

    var sortedLessons: [LessonItem] {
        lessons.sorted { $0.order < $1.order }
    }

    var totalEstimatedMinutes: Int {
        lessons.compactMap(\.estimatedMinutes).reduce(0, +)
    }
}

struct LessonItem: Codable, Identifiable, Hashable, Sendable {
    let id: String
    let order: Int
    let title: String
    let estimatedMinutes: Int?
    let coreRule: String
    let pitfall: String?
    let equationImpact: EquationImpact?
    let journalEntry: JournalEntryData?
}

struct EquationImpact: Codable, Hashable, Sendable {
    let description: String?
    let assets: String
    let liabilities: String
    let equity: String
}

struct JournalEntryData: Codable, Hashable, Sendable {
    let lines: [JournalEntryLine]
}

struct JournalEntryLine: Codable, Hashable, Identifiable, Sendable {
    var id: String { "\(account)-\(debit)-\(credit)" }
    let account: String
    let debit: Double
    let credit: Double
}

enum FlashcardType: String, Codable, CaseIterable, Sendable {
    case concept
    case normalBalance
    case journalEntry
    case formula

    var displayLabel: String {
        switch self {
        case .concept: return "Concept"
        case .normalBalance: return "Normal Balance"
        case .journalEntry: return "Journal Entry"
        case .formula: return "Formula"
        }
    }
}

struct AccountMeta: Codable, Hashable, Sendable {
    let accountType: String
    let normalBalance: String
    let statement: String
}

struct FlashcardItem: Codable, Identifiable, Hashable, Sendable {
    let id: String
    let title: String
    let type: FlashcardType
    let front: String
    let back: String
    let hint: String?
    let accountMeta: AccountMeta?

    var primaryBadgeText: String {
        if let accountType = accountMeta?.accountType, !accountType.isEmpty {
            return accountType
        }
        return type.displayLabel
    }
}

struct ChapterFlashcardEntry: Identifiable, Hashable, Sendable {
    var id: String { card.id }
    let chapterNumber: Int
    let chapterTitle: String
    let card: FlashcardItem

    var chapterTag: String {
        "Ch. \(chapterNumber)"
    }

    var sectionHeading: String {
        "Ch. \(chapterNumber): \(chapterTitle)"
    }
}
