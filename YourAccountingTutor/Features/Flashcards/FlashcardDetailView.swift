import SwiftUI

/// Single-card detail and tap-to-flip 3D view pushed from FlashcardsHomeView.
struct FlashcardDetailView: View {
    let entry: ChapterFlashcardEntry

    @Environment(\.colorScheme) private var colorScheme
    @State private var isFlipped = false
    @State private var showHint = false

    private var palette: ThemePalette {
        ThemePalette.classicLedger(for: colorScheme)
    }

    private var card: FlashcardItem {
        entry.card
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                // Header Tag
                HStack {
                    Text(entry.sectionHeading)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(palette.textMuted)
                    Spacer()
                    Text(card.type.displayLabel)
                        .font(.caption2.weight(.bold))
                        .padding(.horizontal, 9)
                        .padding(.vertical, 4)
                        .background(palette.primarySoft)
                        .foregroundStyle(palette.primary)
                        .clipShape(Capsule())
                }

                // 3D Tap-to-Flip Card
                ZStack {
                    frontFace
                        .opacity(isFlipped ? 0 : 1)
                        .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))

                    backFace
                        .opacity(isFlipped ? 1 : 0)
                        .rotation3DEffect(.degrees(isFlipped ? 0 : -180), axis: (x: 0, y: 1, z: 0))
                }
                .frame(maxWidth: .infinity)
                .frame(minHeight: 310)
                .contentShape(Rectangle())
                .onTapGesture {
                    withAnimation(.spring(response: 0.45, dampingFraction: 0.8)) {
                        isFlipped.toggle()
                    }
                }
                .accessibilityAddTraits(.isButton)
                .accessibilityHint("Double tap to flip the flashcard")

                // Optional Hint Toggle
                if !isFlipped, let hint = card.hint, !hint.isEmpty {
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            showHint.toggle()
                        }
                    } label: {
                        Label(showHint ? hint : "Show Hint", systemImage: "lightbulb")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(palette.liability)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 9)
                            .frame(maxWidth: .infinity)
                            .background(palette.liabilitySoft)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }

                // Flip Button
                Button {
                    withAnimation(.spring(response: 0.45, dampingFraction: 0.8)) {
                        isFlipped.toggle()
                    }
                } label: {
                    Label(
                        isFlipped ? "Show Front" : "Flip to See Answer",
                        systemImage: "arrow.triangle.2.circlepath"
                    )
                    .font(.subheadline.weight(.bold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(palette.primary)
                    .foregroundStyle(palette.primaryText)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
                .buttonStyle(.plain)
            }
            .padding(16)
        }
        .background(palette.background)
        .navigationTitle(card.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var frontFace: some View {
        VStack(spacing: 14) {
            HStack {
                Text("FRONT")
                    .font(.caption2.weight(.bold))
                    .tracking(0.6)
                    .foregroundStyle(palette.primary)
                Spacer()
                Label("Tap to flip", systemImage: "arrow.triangle.2.circlepath")
                    .font(.caption2)
                    .foregroundStyle(palette.textMuted)
            }

            Spacer()

            Text(card.title)
                .font(.title2.weight(.bold))
                .multilineTextAlignment(.center)
                .foregroundStyle(palette.textPrimary)

            Text(card.front)
                .font(.body)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .foregroundStyle(palette.textMuted)

            Spacer()
        }
        .padding(20)
        .frame(maxWidth: .infinity, minHeight: 310)
        .ledgerCard(palette: palette, cornerRadius: 20)
    }

    private var backFace: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("ANSWER")
                    .font(.caption2.weight(.bold))
                    .tracking(0.6)
                    .foregroundStyle(palette.asset)
                Spacer()
                Label("Tap to flip back", systemImage: "arrow.triangle.2.circlepath")
                    .font(.caption2)
                    .foregroundStyle(palette.textMuted)
            }

            if let meta = card.accountMeta {
                HStack(spacing: 8) {
                    metaBadge(meta.accountType, fg: palette.liability, bg: palette.liabilitySoft)
                    metaBadge("Normal: \(meta.normalBalance)", fg: palette.equity, bg: palette.equitySoft)
                }
                Label(meta.statement, systemImage: "doc.text.fill")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(palette.primary)
            }

            Spacer(minLength: 4)

            Text(card.back)
                .font(.body)
                .lineSpacing(4)
                .foregroundStyle(palette.textPrimary)

            Spacer(minLength: 4)
        }
        .padding(20)
        .frame(maxWidth: .infinity, minHeight: 310, alignment: .leading)
        .background(palette.card)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(palette.primary, lineWidth: 1.5)
        )
    }

    private func metaBadge(_ text: String, fg: Color, bg: Color) -> some View {
        Text(text)
            .font(.caption.weight(.bold))
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(bg)
            .foregroundStyle(fg)
            .clipShape(Capsule())
    }
}
