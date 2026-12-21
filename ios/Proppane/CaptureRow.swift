import SwiftUI

struct CaptureRow: View {
    let item: CaptureItem

    var body: some View {
        ContentCard {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: item.kind.symbol)
                    .font(.title3)
                    .foregroundStyle(ProppaneTheme.teal)
                    .frame(width: 44, height: 44)
                    .background(ProppaneTheme.teal.opacity(0.12), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(item.title)
                            .font(.headline)
                            .foregroundStyle(ProppaneTheme.ink)
                        Spacer()
                        Text(item.room)
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(ProppaneTheme.inkSoft)
                    }

                    Text(item.detail)
                        .font(.subheadline)
                        .foregroundStyle(ProppaneTheme.inkSoft)
                        .fixedSize(horizontal: false, vertical: true)

                    HStack {
                        StatusChip(status: item.status)
                        Spacer()
                        if let amount = item.amount {
                            Text(MoneyFormat.idr(amount))
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(ProppaneTheme.teal)
                        }
                    }
                }
            }
        }
        .accessibilityElement(children: .combine)
    }
}

struct StatusChip: View {
    let status: CaptureStatus

    var body: some View {
        Text(status.rawValue)
            .font(.caption.weight(.semibold))
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .foregroundStyle(foreground)
            .background(foreground.opacity(0.12), in: Capsule())
    }

    private var foreground: Color {
        switch status {
        case .confirmed: ProppaneTheme.teal
        case .waiting: ProppaneTheme.gold
        case .watching: ProppaneTheme.inkSoft
        }
    }
}
