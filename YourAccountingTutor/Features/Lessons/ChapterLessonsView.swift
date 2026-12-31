import SwiftUI
import SwiftData

/// Level 2 of Tab 1 (Lessons): Ordered list of bite-sized lessons inside a chapter.
struct ChapterLessonsView: View {
    let chapter: ChapterDocument

    @Environment(\.colorScheme) private var colorScheme
    @Query private var progressRecords: [LessonProgress]

    private var palette: ThemePalette {
        ThemePalette.classicLedger(for: colorScheme)
    }

    private var completedIDs: Set<String> {
        Set(progressRecords.filter(\.isCompleted).map(\.lessonID))
    }

    private var orderedLessons: [LessonItem] {
        chapter.sortedLessons
    }

    var body: some View {
        let total = orderedLessons.count
        let done = orderedLessons.filter { completedIDs.contains($0.id) }.count
        let ratio = total > 0 ? Double(done) / Double(total) : 0
        let totalMinutes = chapter.totalEstimatedMinutes

        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Chapter Summary Card
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("CHAPTER \(chapter.chapterNumber)")
                            .font(.caption2.weight(.bold))
                            .tracking(0.6)
                            .foregroundStyle(palette.primary)
                        Spacer()
                        Text("\(done)/\(total) done")
                            .font(.caption.weight(.bold).monospacedDigit())
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(done == total && total > 0 ? palette.assetSoft : palette.primarySoft)
                            .foregroundStyle(done == total && total > 0 ? palette.asset : palette.primary)
                            .clipShape(Capsule())
                    }

                    Text(chapter.title)
                        .font(.title3.weight(.bold))
                        .foregroundStyle(palette.textPrimary)

                    if let subtitle = chapter.subtitle, !subtitle.isEmpty {
                        Text(subtitle)
                            .font(.subheadline)
                            .foregroundStyle(palette.textMuted)
                    }

                    if totalMinutes > 0 {
                        Label("\(totalMinutes) min total read", systemImage: "clock")
                            .font(.caption)
                            .foregroundStyle(palette.textMuted)
                    }

                    ProgressView(value: ratio)
                        .tint(done == total && total > 0 ? palette.asset : palette.primary)
                        .background(palette.cardAlt)
                        .clipShape(Capsule())
                        .padding(.top, 2)
                }
                .padding(16)
                .ledgerCard(palette: palette)

                // Ordered Bite-Sized Lessons
                if orderedLessons.isEmpty {
                    ContentUnavailableView(
                        "No Lessons Yet",
                        systemImage: "doc.text",
                        description: Text("Add lessons to this chapter JSON file to start studying.")
                    )
                    .padding(.top, 24)
                } else {
                    VStack(spacing: 10) {
                        ForEach(orderedLessons) { lesson in
                            NavigationLink(value: lesson) {
                                lessonRow(lesson, isCompleted: completedIDs.contains(lesson.id))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .padding(16)
        }
        .background(palette.background)
        .navigationTitle("Ch. \(chapter.chapterNumber)")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(for: LessonItem.self) { lesson in
            LessonReaderView(chapter: chapter, lesson: lesson)
        }
    }

    private func lessonRow(_ lesson: LessonItem, isCompleted: Bool) -> some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(isCompleted ? palette.assetSoft : palette.primarySoft)
                    .frame(width: 34, height: 34)
                if isCompleted {
                    Image(systemName: "checkmark")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(palette.asset)
                } else {
                    Text("\(lesson.order)")
                        .font(.caption.weight(.bold).monospacedDigit())
                        .foregroundStyle(palette.primary)
                }
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(lesson.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(palette.textPrimary)
                    .multilineTextAlignment(.leading)

                if let mins = lesson.estimatedMinutes, mins > 0 {
                    Text("\(mins) min read")
                        .font(.caption)
                        .foregroundStyle(palette.textMuted)
                }
            }

            Spacer(minLength: 4)
            Image(systemName: "chevron.right")
                .font(.caption.weight(.bold))
                .foregroundStyle(palette.textMuted)
        }
        .padding(14)
        .ledgerCard(palette: palette, cornerRadius: 14)
    }
}
