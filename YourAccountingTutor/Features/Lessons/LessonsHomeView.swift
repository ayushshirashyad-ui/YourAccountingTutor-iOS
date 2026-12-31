import SwiftUI
import SwiftData

/// Level 1 of Tab 1 (Lessons): List of loaded chapters sorted by chapterNumber.
struct LessonsHomeView: View {
    @Environment(CurriculumStore.self) private var store
    @Environment(\.colorScheme) private var colorScheme
    @Query private var progressRecords: [LessonProgress]

    private var palette: ThemePalette {
        ThemePalette.classicLedger(for: colorScheme)
    }

    private var completedIDs: Set<String> {
        Set(progressRecords.filter(\.isCompleted).map(\.lessonID))
    }

    var body: some View {
        NavigationStack {
            Group {
                if store.chapters.isEmpty {
                    ContentUnavailableView(
                        "Coming Soon",
                        systemImage: "book.pages",
                        description: Text("Lessons will appear here as chapters are added.")
                    )
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(palette.background)
                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(store.chapters) { chapter in
                                NavigationLink(value: chapter) {
                                    chapterRow(chapter)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(16)
                    }
                    .background(palette.background)
                    .navigationDestination(for: ChapterDocument.self) { chapter in
                        ChapterLessonsView(chapter: chapter)
                    }
                }
            }
            .navigationTitle("Lessons")
        }
    }

    private func chapterRow(_ chapter: ChapterDocument) -> some View {
        let total = chapter.lessons.count
        let done = chapter.lessons.filter { completedIDs.contains($0.id) }.count
        let ratio = total > 0 ? Double(done) / Double(total) : 0
        let totalMinutes = chapter.totalEstimatedMinutes

        return VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(done == total && total > 0 ? palette.assetSoft : palette.primarySoft)
                        .frame(width: 44, height: 44)
                    if done == total && total > 0 {
                        Image(systemName: "checkmark")
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(palette.asset)
                    } else {
                        Text("\(chapter.chapterNumber)")
                            .font(.subheadline.weight(.bold).monospacedDigit())
                            .foregroundStyle(palette.primary)
                    }
                }

                VStack(alignment: .leading, spacing: 3) {
                    Text(chapter.title)
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(palette.textPrimary)
                        .multilineTextAlignment(.leading)

                    HStack(spacing: 6) {
                        Text("\(total) \(total == 1 ? "lesson" : "lessons")")
                        if totalMinutes > 0 {
                            Text("•")
                            Text("\(totalMinutes) min")
                        }
                        Text("•")
                        Text("\(done) / \(total) completed")
                    }
                    .font(.caption)
                    .foregroundStyle(palette.textMuted)
                }

                Spacer(minLength: 4)
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(palette.textMuted)
            }

            ProgressView(value: ratio)
                .tint(done == total && total > 0 ? palette.asset : palette.primary)
                .background(palette.cardAlt)
                .clipShape(Capsule())
        }
        .padding(14)
        .ledgerCard(palette: palette)
    }
}
