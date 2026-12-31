import SwiftUI

struct JournalEntryTableView: View {
    let entry: JournalEntryData
    let palette: ThemePalette

    private var isBalanced: Bool {
        AccountingValidator.isBalanced(entry)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("GENERAL JOURNAL")
                    .font(.caption2.weight(.bold))
                    .tracking(0.6)
                    .foregroundStyle(palette.primary)
                Spacer()
                Text(isBalanced ? "Balanced" : "Unbalanced")
                    .font(.caption2.weight(.bold))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(isBalanced ? palette.assetSoft : palette.liabilitySoft)
                    .foregroundStyle(isBalanced ? palette.asset : palette.liability)
                    .clipShape(Capsule())
            }

            HStack {
                Text("Account")
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text("Debit")
                    .frame(width: 78, alignment: .trailing)
                Text("Credit")
                    .frame(width: 78, alignment: .trailing)
            }
            .font(.caption.weight(.semibold))
            .foregroundStyle(palette.textMuted)
            .padding(.bottom, 5)
            .overlay(alignment: .bottom) {
                Rectangle().fill(palette.border).frame(height: 1)
            }

            ForEach(entry.lines) { line in
                let isCredit = line.credit > 0 && line.debit == 0
                HStack(alignment: .top) {
                    Text(line.account)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(palette.textPrimary)
                        .padding(.leading, isCredit ? 16 : 0)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text(line.debit > 0 ? AmountFormat.plain(line.debit) : "—")
                        .font(.subheadline.weight(isCredit ? .regular : .semibold).monospacedDigit())
                        .foregroundStyle(line.debit > 0 ? palette.asset : palette.textMuted)
                        .frame(width: 78, alignment: .trailing)
                    Text(line.credit > 0 ? AmountFormat.plain(line.credit) : "—")
                        .font(.subheadline.weight(isCredit ? .semibold : .regular).monospacedDigit())
                        .foregroundStyle(line.credit > 0 ? palette.equity : palette.textMuted)
                        .frame(width: 78, alignment: .trailing)
                }
                .padding(.vertical, 2)
            }
        }
        .padding(14)
        .ledgerCard(palette: palette, cornerRadius: 14)
    }
}
