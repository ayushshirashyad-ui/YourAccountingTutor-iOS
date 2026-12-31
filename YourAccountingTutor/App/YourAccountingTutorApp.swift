import SwiftUI
import SwiftData
import Observation

@MainActor
@Observable
final class CurriculumStore {
    let chapters: [ChapterDocument]

    var allFlashcardEntries: [ChapterFlashcardEntry] {
        chapters.flatMap { chapter in
            chapter.flashcards.map { card in
                ChapterFlashcardEntry(
                    chapterNumber: chapter.chapterNumber,
                    chapterTitle: chapter.title,
                    card: card
                )
            }
        }
    }

    init(chapters: [ChapterDocument] = ContentLoader.loadChapters()) {
        self.chapters = chapters
    }
}

@main
struct YourAccountingTutorApp: App {
    @State private var store = CurriculumStore()

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([LessonProgress.self])
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        do {
            return try ModelContainer(for: schema, configurations: [config])
        } catch {
            fatalError("Could not create SwiftData ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environment(store)
        }
        .modelContainer(sharedModelContainer)
    }
}
