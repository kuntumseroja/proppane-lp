import SwiftUI

struct DecisionDetailView: View {
    @Environment(CaptureStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let decision: DecisionItem

    var body: some View {
        ZStack {
            CrystalBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    ContentCard {
                        VStack(alignment: .leading, spacing: 8) {
                            Text(decision.title)
                                .font(.title2.weight(.semibold))
                            Text(decision.reason)
                                .foregroundStyle(ProppaneTheme.inkSoft)
                        }
                    }

                    ContentCard {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Draf balasan")
                                .font(.headline)
                            Text(decision.proposedReply)
                                .foregroundStyle(ProppaneTheme.ink)
                        }
                    }
                }
                .padding(20)
                .padding(.bottom, 88)
            }
        }
        .navigationTitle("Tinjau")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            actionBar
        }
    }

    private var actionBar: some View {
        GlassEffectContainer(spacing: 12) {
            HStack(spacing: 12) {
                Button("Tahan") {
                    store.hold(decision)
                    dismiss()
                }
                .buttonStyle(.glass)
                .frame(maxWidth: .infinity, minHeight: 44)

                Button("Setujui kirim") {
                    store.approve(decision)
                    dismiss()
                }
                .buttonStyle(.glassProminent)
                .tint(ProppaneTheme.teal)
                .frame(maxWidth: .infinity, minHeight: 44)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
        }
        .animation(reduceMotion ? nil : .snappy, value: store.decisions.count)
    }
}
