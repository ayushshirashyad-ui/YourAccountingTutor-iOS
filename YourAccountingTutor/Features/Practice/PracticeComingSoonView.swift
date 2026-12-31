import SwiftUI

struct PracticeComingSoonView: View {
    @Environment(\.colorScheme) private var colorScheme

    private var palette: ThemePalette {
        ThemePalette.classicLedger(for: colorScheme)
    }

    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Coming Soon",
                systemImage: "checklist",
                description: Text("Random flashcard quizzes, drills, and practice labs will be added in a future update.")
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(palette.background)
            .navigationTitle("Practice")
        }
    }
}
