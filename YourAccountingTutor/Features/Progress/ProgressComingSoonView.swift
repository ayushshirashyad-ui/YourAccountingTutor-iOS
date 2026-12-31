import SwiftUI

struct ProgressComingSoonView: View {
    @Environment(\.colorScheme) private var colorScheme

    private var palette: ThemePalette {
        ThemePalette.classicLedger(for: colorScheme)
    }

    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Coming Soon",
                systemImage: "chart.bar.xaxis",
                description: Text("Study streaks and mastery analytics will be added in a future update.")
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(palette.background)
            .navigationTitle("Progress")
        }
    }
}
