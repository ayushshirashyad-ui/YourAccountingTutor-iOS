import XCTest
@testable import YourAccountingTutor

final class ContentIntegrityTests: XCTestCase {
    /// Passes cleanly with zero files in Resources/Curriculum/,
    /// and automatically validates every added *.json chapter file.
    func testBundledChaptersDecodeAndValidate() {
        let chapters = ContentLoader.loadChapters()
        var seenIDs = Set<String>()

        for chapter in chapters {
            XCTAssertTrue(
                seenIDs.insert(chapter.id).inserted,
                "Duplicate chapter ID: \(chapter.id)"
            )
            XCTAssertFalse(chapter.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)

            for lesson in chapter.lessons {
                XCTAssertTrue(
                    seenIDs.insert(lesson.id).inserted,
                    "Duplicate lesson ID: \(lesson.id)"
                )
                XCTAssertFalse(lesson.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                if let entry = lesson.journalEntry {
                    XCTAssertTrue(
                        AccountingValidator.isBalanced(entry),
                        "Unbalanced journal entry in lesson \(lesson.id)"
                    )
                }
            }

            for card in chapter.flashcards {
                XCTAssertTrue(
                    seenIDs.insert(card.id).inserted,
                    "Duplicate flashcard ID: \(card.id)"
                )
                XCTAssertFalse(
                    card.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
                    "Empty flashcard title in \(card.id)"
                )
            }
        }
    }

    func testDecodeValidChapterDocumentFromData() throws {
        let json = """
        {
          "id": "ch05",
          "chapterNumber": 5,
          "title": "Accounting Equation",
          "subtitle": "Foundations",
          "lessons": [
            {
              "id": "ch05_l01",
              "order": 1,
              "title": "The Equation",
              "estimatedMinutes": 4,
              "coreRule": "Assets = Liabilities + Stockholders' Equity.",
              "pitfall": "Credits do not always decrease an account.",
              "equationImpact": {
                "description": "Issued stock for $5,000 cash",
                "assets": "+$5,000",
                "liabilities": "$0",
                "equity": "+$5,000"
              },
              "journalEntry": {
                "lines": [
                  { "account": "Cash", "debit": 5000, "credit": 0 },
                  { "account": "Common Stock", "debit": 0, "credit": 5000 }
                ]
              }
            }
          ],
          "flashcards": [
            {
              "id": "ch05_c01",
              "title": "Unearned Revenue",
              "type": "normalBalance",
              "front": "Cash received before services are performed.",
              "back": "Increases with a Credit.",
              "hint": "Obligation owed to customer.",
              "accountMeta": {
                "accountType": "Liability",
                "normalBalance": "Credit",
                "statement": "Balance Sheet"
              }
            }
          ]
        }
        """.data(using: .utf8)!

        let chapter = try JSONDecoder().decode(ChapterDocument.self, from: json)
        XCTAssertEqual(chapter.chapterNumber, 5)
        XCTAssertEqual(chapter.totalEstimatedMinutes, 4)
        XCTAssertEqual(chapter.flashcards.first?.title, "Unearned Revenue")
        XCTAssertTrue(AccountingValidator.isBalanced(chapter.lessons[0].journalEntry!))
    }
}
