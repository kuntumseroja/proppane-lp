import SwiftUI

struct DecisionsView: View {
    @Environment(CaptureStore.self) private var store

    var body: some View {
        ZStack {
            CrystalBackground()

            if store.decisions.isEmpty {
                ContentUnavailableView(
                    "Tidak ada keputusan",
                    systemImage: "checkmark.seal",
                    description: Text("Semua kiriman sudah kamu tinjau.")
                )
            } else {
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(store.decisions) { decision in
                            NavigationLink(value: decision) {
                                DecisionCard(decision: decision)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(20)
                }
            }
        }
        .navigationTitle("Keputusan")
        .navigationDestination(for: DecisionItem.self) { decision in
            DecisionDetailView(decision: decision)
        }
    }
}

struct DecisionCard: View {
    let decision: DecisionItem

    var body: some View {
        ContentCard {
            VStack(alignment: .leading, spacing: 8) {
                Label(decision.kind.rawValue, systemImage: decision.kind.symbol)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(ProppaneTheme.teal)
                Text(decision.title)
                    .font(.headline)
                    .foregroundStyle(ProppaneTheme.ink)
                Text(decision.reason)
                    .font(.subheadline)
                    .foregroundStyle(ProppaneTheme.inkSoft)
            }
        }
        .accessibilityElement(children: .combine)
    }
}
