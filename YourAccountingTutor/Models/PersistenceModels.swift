import Foundation
import SwiftData

@Model
final class LessonProgress {
    @Attribute(.unique) var lessonID: String
    var isCompleted: Bool
    var lastOpenedAt: Date

    init(
        lessonID: String,
        isCompleted: Bool = false,
        lastOpenedAt: Date = Date()
    ) {
        self.lessonID = lessonID
        self.isCompleted = isCompleted
        self.lastOpenedAt = lastOpenedAt
    }
}
