import SwiftUI

enum FlashcardSortMode: String, CaseIterable, Identifiable {
    case byChapter = "By Chapter"
    case alphabetical = "A–Z"

    var id: String { rawValue }
}

/// Tab 2 (Flashcards): Searchable, browsable reference index of card titles.
struct FlashcardsHomeView: View {
    @Environment(CurriculumStore.self) private var store
    @Environment(\.colorScheme) private var colorScheme

    @State private var searchText = ""
    @State private var sortMode: FlashcardSortMode = .byChapter

    private var palette: ThemePalette {
        ThemePalette.classicLedger(for: colorScheme)
    }

    private var allEntries: [ChapterFlashcardEntry] {
        store.allFlashcardEntries
    }

    private var filteredEntries: [ChapterFlashcardEntry] {
        let trimmed = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return allEntries }
        let q = trimmed.lowercased()
        return allEntries.filter { entry in
            entry.card.title.lowercased().contains(q)
                || entry.card.front.lowercased().contains(q)
                || entry.card.back.lowercased().contains(q)
                || (entry.card.accountMeta?.accountType.lowercased().contains(q) ?? false)
        }
    }

    private var groupedByChapter: [(heading: String, entries: [ChapterFlashcardEntry])] {
        let grouped = Dictionary(grouping: filteredEntries) { $0.chapterNumber }
        return grouped.keys.sorted().compactMap { num in
            guard let items = grouped[num], let first = items.first else { return nil }
            let sortedItems = items.sorted {
                $0.card.title.localizedCaseInsensitiveCompare($1.card.title) == .orderedAscending
            }
            return (first.sectionHeading, sortedItems)
        }
    }

    private var sortedAlphabetically: [ChapterFlashcardEntry] {
        filteredEntries.sorted {
            $0.card.title.localizedCaseInsensitiveCompare($1.card.title) == .orderedAscending
        }
    }

    var body: some View {
        NavigationStack {
            Group {
                if allEntries.isEmpty {
                    ContentUnavailableView(
                        "Coming Soon",
                        systemImage: "rectangle.on.rectangle.angled",
                        description: Text("Flashcards will appear here as chapters are added.")
                    )
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(palette.background)
                } else {
                    VStack(spacing: 0) {
                        Picker("Sort", selection: $sortMode) {
                            ForEach(FlashcardSortMode.allCases) { mode in
                                Text(mode.rawValue).tag(mode)
                            }
                        }
                        .pickerStyle(.segmented)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(palette.background)

                        if filteredEntries.isEmpty {
                            ContentUnavailableView.search(text: searchText)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .background(palette.background)
                        } else {
                            ScrollView {
                                LazyVStack(alignment: .leading, spacing: 14) {
                                    switch sortMode {
                                    case .byChapter:
                                        ForEach(groupedByChapter, id: \.heading) { group in
                                            VStack(alignment: .leading, spacing: 8) {
                                                Text(group.heading.uppercased())
                                                    .font(.caption2.weight(.bold))
                                                    .tracking(0.6)
                                                    .foregroundStyle(palette.textMuted)
                                                    .padding(.horizontal, 4)

                                                ForEach(group.entries) { entry in
                                                    NavigationLink(value: entry) {
                                                        cardRow(entry)
                                                    }
                                                    .buttonStyle(.plain)
                                                }
                                            }
                                        }
                                    case .alphabetical:
                                        ForEach(sortedAlphabetically) { entry in
                                            NavigationLink(value: entry) {
                                                cardRow(entry)
                                            }
                                            .buttonStyle(.plain)
                                        }
                                    }
                                }
                                .padding(16)
                            }
                            .background(palette.background)
                        }
                    }
                    .navigationDestination(for: ChapterFlashcardEntry.self) { entry in
                        FlashcardDetailView(entry: entry)
                    }
                }
            }
            .navigationTitle("Flashcards")
            .searchable(text: $searchText, prompt: "Search terms, definitions, or types")
        }
    }

    private func cardRow(_ entry: ChapterFlashcardEntry) -> some View {
        let (badgeFG, badgeBG) = badgeColors(for: entry.card)
        return HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(entry.card.title)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(palette.textPrimary)
                    .multilineTextAlignment(.leading)

                HStack(spacing: 6) {
                    Text(entry.card.primaryBadgeText)
                        .font(.caption2.weight(.bold))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(badgeBG)
                        .foregroundStyle(badgeFG)
                        .clipShape(Capsule())

                    Text(entry.chapterTag)
                        .font(.caption2.weight(.semibold))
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

    private func badgeColors(for card: FlashcardItem) -> (Color, Color) {
        if let type = card.accountMeta?.accountType.lowercased() {
            if type.contains("asset") { return (palette.asset, palette.assetSoft) }
            if type.contains("liability") { return (palette.liability, palette.liabilitySoft) }
            if type.contains("equity") { return (palette.equity, palette.equitySoft) }
        }
        switch card.type {
        case .normalBalance: return (palette.liability, palette.liabilitySoft)
        case .journalEntry: return (palette.asset, palette.assetSoft)
        case .formula: return (palette.equity, palette.equitySoft)
        case .concept: return (palette.primary, palette.primarySoft)
        }
    }
}
