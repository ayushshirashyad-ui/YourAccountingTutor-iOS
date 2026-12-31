import SwiftUI

struct EquationImpactView: View {
    let impact: EquationImpact
    let palette: ThemePalette

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(impact.description?.isEmpty == false ? impact.description! : "Accounting Equation Impact")
                .font(.caption.weight(.bold))
                .foregroundStyle(palette.textMuted)

            HStack(spacing: 8) {
                impactColumn(
                    title: "Assets",
                    value: impact.assets,
                    tint: impact.assets == "$0" ? palette.textMuted : palette.asset,
                    background: impact.assets == "$0" ? palette.cardAlt : palette.assetSoft
                )
                Text("=")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(palette.textMuted)
                impactColumn(
                    title: "Liabilities",
                    value: impact.liabilities,
                    tint: impact.liabilities == "$0" ? palette.textMuted : palette.liability,
                    background: impact.liabilities == "$0" ? palette.cardAlt : palette.liabilitySoft
                )
                Text("+")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(palette.textMuted)
                impactColumn(
                    title: "Equity",
                    value: impact.equity,
                    tint: impact.equity == "$0" ? palette.textMuted : palette.equity,
                    background: impact.equity == "$0" ? palette.cardAlt : palette.equitySoft
                )
            }
        }
        .padding(14)
        .ledgerCard(palette: palette, cornerRadius: 14)
        .accessibilityElement(children: .combine)
    }

    private func impactColumn(title: String, value: String, tint: Color, background: Color) -> some View {
        VStack(spacing: 3) {
            Text(title)
                .font(.caption2.weight(.bold))
                .foregroundStyle(tint)
            Text(value)
                .font(.caption.weight(.bold).monospacedDigit())
                .foregroundStyle(tint)
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.75)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 9)
        .padding(.horizontal, 4)
        .background(background)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}
