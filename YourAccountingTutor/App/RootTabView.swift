import SwiftUI

enum AppTab: Hashable {
    case lessons
    case flashcards
    case practice
    case progress
}

struct RootTabView: View {
    @Environment(\.colorScheme) private var colorScheme
    @State private var selectedTab: AppTab = .lessons

    private var palette: ThemePalette {
        ThemePalette.classicLedger(for: colorScheme)
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            LessonsHomeView()
                .tabItem {
                    Label("Lessons", systemImage: "book.pages")
                }
                .tag(AppTab.lessons)

            FlashcardsHomeView()
                .tabItem {
                    Label("Flashcards", systemImage: "rectangle.on.rectangle.angled")
                }
                .tag(AppTab.flashcards)

            PracticeComingSoonView()
                .tabItem {
                    Label("Practice", systemImage: "checklist")
                }
                .tag(AppTab.practice)

            ProgressComingSoonView()
                .tabItem {
                    Label("Progress", systemImage: "chart.bar.xaxis")
                }
                .tag(AppTab.progress)
        }
        .tint(palette.primary)
    }
}
