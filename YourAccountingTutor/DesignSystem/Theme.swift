import SwiftUI

/// Classic Ledger (Option A) design tokens supporting Light and Dark mode.
struct ThemePalette {
    let background: Color
    let card: Color
    let cardAlt: Color
    let border: Color
    let textPrimary: Color
    let textMuted: Color
    let primary: Color
    let primaryText: Color
    let primarySoft: Color
    let asset: Color          // Balanced / Completed / Positive
    let assetSoft: Color
    let liability: Color      // Warning / Pitfall / Liability badge
    let liabilitySoft: Color
    let equity: Color         // Equity / Formula highlight
    let equitySoft: Color

    static func classicLedger(for scheme: ColorScheme) -> ThemePalette {
        switch scheme {
        case .dark:
            return ThemePalette(
                background: Color(hex: 0x0E1525),
                card: Color(hex: 0x182235),
                cardAlt: Color(hex: 0x212E46),
                border: Color(hex: 0x2A3955),
                textPrimary: Color(hex: 0xF1F5F9),
                textMuted: Color(hex: 0x94A3B8),
                primary: Color(hex: 0x5B8DEF),
                primaryText: Color(hex: 0x08101E),
                primarySoft: Color(hex: 0x1E3154),
                asset: Color(hex: 0x34D399),
                assetSoft: Color(hex: 0x11382B),
                liability: Color(hex: 0xFBBF24),
                liabilitySoft: Color(hex: 0x3B2B10),
                equity: Color(hex: 0x818CF8),
                equitySoft: Color(hex: 0x252652)
            )
        default:
            return ThemePalette(
                background: Color(hex: 0xF4F6FA),
                card: Color(hex: 0xFFFFFF),
                cardAlt: Color(hex: 0xEDF1F7),
                border: Color(hex: 0xDCE3EE),
                textPrimary: Color(hex: 0x101828),
                textMuted: Color(hex: 0x526075),
                primary: Color(hex: 0x1B365D),
                primaryText: .white,
                primarySoft: Color(hex: 0xE6ECF5),
                asset: Color(hex: 0x0F8A55),
                assetSoft: Color(hex: 0xE5F6EE),
                liability: Color(hex: 0xD97706),
                liabilitySoft: Color(hex: 0xFEF3C7),
                equity: Color(hex: 0x4F46E5),
                equitySoft: Color(hex: 0xEEF2FF)
            )
        }
    }
}

extension View {
    func ledgerCard(palette: ThemePalette, cornerRadius: CGFloat = 16) -> some View {
        self
            .background(palette.card)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(palette.border, lineWidth: 1)
            )
    }
}

extension Color {
    init(hex: UInt32, alpha: Double = 1.0) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8) & 0xFF) / 255.0
        let b = Double(hex & 0xFF) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: alpha)
    }
}

enum AmountFormat {
    static func plain(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        let hasCents = value.truncatingRemainder(dividingBy: 1) != 0
        formatter.minimumFractionDigits = hasCents ? 2 : 0
        formatter.maximumFractionDigits = hasCents ? 2 : 0
        return formatter.string(from: NSNumber(value: value)) ?? "0"
    }
}
