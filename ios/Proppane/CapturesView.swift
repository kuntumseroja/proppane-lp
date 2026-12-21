import SwiftUI

struct CapturesView: View {
    @Environment(CaptureStore.self) private var store
    @State private var filter: CaptureKind?

    var body: some View {
        ZStack {
            CrystalBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    filterRow
                    ForEach(filtered) { item in
                        NavigationLink(value: item) {
                            CaptureRow(item: item)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(20)
                .padding(.bottom, 12)
            }
        }
        .navigationTitle("Tangkapan")
        .navigationDestination(for: CaptureItem.self) { item in
            CaptureDetailView(item: item)
        }
    }

    private var filtered: [CaptureItem] {
        guard let filter else { return store.captures }
        return store.captures.filter { $0.kind == filter }
    }

    private var filterRow: some View {
        GlassEffectContainer(spacing: 8) {
            HStack(spacing: 8) {
                filterChip(title: "Semua", selected: filter == nil) {
                    filter = nil
                }
                ForEach(CaptureKind.allCases) { kind in
                    filterChip(title: kind.rawValue, selected: filter == kind) {
                        filter = kind
                    }
                }
            }
        }
    }

    private func filterChip(title: String, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
                .frame(minHeight: 44)
                .padding(.horizontal, 10)
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.glass)
        .tint(selected ? ProppaneTheme.teal : ProppaneTheme.inkSoft)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}
