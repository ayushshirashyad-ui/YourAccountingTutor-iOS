import SwiftUI
import SwiftData

/// Level 3 of Tab 1 (Lessons): Focused bite-sized lesson reader.
struct LessonReaderView: View {
    let chapter: ChapterDocument
    let lesson: LessonItem

    @Environment(\.modelContext) private var modelContext
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dismiss) private var dismiss
    @Query private var progressRecords: [LessonProgress]

    @State private var currentLesson: LessonItem

    init(chapter: ChapterDocument, lesson: LessonItem) {
        self.chapter = chapter
        self.lesson = lesson
        _currentLesson = State(initialValue: lesson)
    }

    private var palette: ThemePalette {
        ThemePalette.classicLedger(for: colorScheme)
    }

    private var orderedLessons: [LessonItem] {
        chapter.sortedLessons
    }

    private var currentIndex: Int? {
        orderedLessons.firstIndex { $0.id == currentLesson.id }
    }

    private var nextLesson: LessonItem? {
        guard let idx = currentIndex, idx + 1 < orderedLessons.count else { return nil }
        return orderedLessons[idx + 1]
    }

    private var progressRecord: LessonProgress? {
        progressRecords.first { $0.lessonID == currentLesson.id }
    }

    private var isCompleted: Bool {
        progressRecord?.isCompleted == true
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Lesson Header & Read-Time Badge
                HStack(spacing: 8) {
                    Text("Lesson \(chapter.chapterNumber).\(currentLesson.order)")
                        .font(.caption.weight(.bold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(palette.primarySoft)
                        .foregroundStyle(palette.primary)
                        .clipShape(Capsule())

                    if let mins = currentLesson.estimatedMinutes, mins > 0 {
                        Text("\(mins) min read")
                            .font(.caption.weight(.medium))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(palette.cardAlt)
                            .foregroundStyle(palette.textMuted)
                            .clipShape(Capsule())
                    }
                    Spacer()
                }

                Text(currentLesson.title)
                    .font(.title2.weight(.bold))
                    .foregroundStyle(palette.textPrimary)

                // Core Rule
                VStack(alignment: .leading, spacing: 6) {
                    Text("CORE RULE")
                        .font(.caption2.weight(.bold))
                        .tracking(0.6)
                        .foregroundStyle(palette.primary)
                    Text(currentLesson.coreRule)
                        .font(.body)
                        .lineSpacing(4)
                        .foregroundStyle(palette.textPrimary)
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .ledgerCard(palette: palette)

                // Optional Accounting Equation Impact
                if let impact = currentLesson.equationImpact {
                    EquationImpactView(impact: impact, palette: palette)
                }

                // Optional Journal Entry Table
                if let entry = currentLesson.journalEntry, !entry.lines.isEmpty {
                    JournalEntryTableView(entry: entry, palette: palette)
                }

                // Optional Pitfall / Common Trap Callout
                if let pitfall = currentLesson.pitfall, !pitfall.isEmpty {
                    VStack(alignment: .leading, spacing: 6) {
                        Label("Common Pitfall", systemImage: "exclamationmark.triangle.fill")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(palette.liability)
                        Text(pitfall)
                            .font(.subheadline)
                            .lineSpacing(3)
                            .foregroundStyle(palette.textPrimary)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(palette.liabilitySoft)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .overlay(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 2)
                            .fill(palette.liability)
                            .frame(width: 4)
                    }
                }

                // 2-Button Action Footer
                HStack(spacing: 10) {
                    Button {
                        toggleComplete()
                    } label: {
                        Label(
                            isCompleted ? "Completed" : "Mark Complete",
                            systemImage: isCompleted ? "checkmark.circle.fill" : "circle"
                        )
                        .font(.subheadline.weight(.bold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 13)
                        .background(isCompleted ? palette.assetSoft : palette.card)
                        .foregroundStyle(isCompleted ? palette.asset : palette.primary)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .stroke(isCompleted ? palette.asset : palette.primary, lineWidth: 1.25)
                        )
                    }
                    .buttonStyle(.plain)

                    Button {
                        if let next = nextLesson {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                currentLesson = next
                            }
                            recordOpened(next.id)
                        } else {
                            dismiss()
                        }
                    } label: {
                        Text(nextLesson != nil ? "Next Lesson" : "Finish Ch. \(chapter.chapterNumber)")
                            .font(.subheadline.weight(.bold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 13)
                            .background(palette.primary)
                            .foregroundStyle(palette.primaryText)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
                .padding(.top, 6)
                .padding(.bottom, 24)
            }
            .padding(16)
        }
        .background(palette.background)
        .navigationTitle("Ch. \(chapter.chapterNumber) Lessons")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            recordOpened(currentLesson.id)
        }
    }

    private func recordOpened(_ lessonID: String) {
        if let existing = progressRecords.first(where: { $0.lessonID == lessonID }) {
            existing.lastOpenedAt = Date()
        } else {
            modelContext.insert(LessonProgress(lessonID: lessonID, isCompleted: false, lastOpenedAt: Date()))
        }
        try? modelContext.save()
    }

    private func toggleComplete() {
        if let existing = progressRecord {
            existing.isCompleted.toggle()
            existing.lastOpenedAt = Date()
        } else {
            modelContext.insert(LessonProgress(lessonID: currentLesson.id, isCompleted: true, lastOpenedAt: Date()))
        }
        try? modelContext.save()
    }
}
