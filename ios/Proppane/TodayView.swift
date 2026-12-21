import SwiftUI

struct TodayView: View {
    @Environment(CaptureStore.self) private var store

    var body: some View {
        ZStack {
            CrystalBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    header
                    ledger
                    queue
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 36)
            }
        }
        .navigationTitle("Proppane")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Label(store.observeOnly ? "Observe" : "Auto", systemImage: store.observeOnly ? "eye" : "bolt")
                    .labelStyle(.titleAndIcon)
                    .font(.subheadline.weight(.semibold))
                    .accessibilityLabel(store.observeOnly ? "Mode observe, merekam tanpa mengirim" : "Mode auto")
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Agen WhatsApp yang diam")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(ProppaneTheme.teal)
            Text("Tangkap sewa dan lead. Kamu yang putuskan kiriman.")
                .font(.title3.weight(.semibold))
                .foregroundStyle(ProppaneTheme.ink)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.top, 4)
    }

    private var ledger: some View {
        ContentCard {
            VStack(alignment: .leading, spacing: 10) {
                Text("Tertangkap hari ini · contoh")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(ProppaneTheme.inkSoft)
                    .textCase(.uppercase)
                    .tracking(0.8)

                Text(MoneyFormat.idr(store.confirmedTotal))
                    .font(.largeTitle.weight(.semibold))
                    .foregroundStyle(ProppaneTheme.teal)
                    .minimumScaleFactor(0.7)
                    .accessibilityLabel("Total tertangkap \(MoneyFormat.idr(store.confirmedTotal))")

                HStack {
                    Label("\(store.captures.filter { $0.kind == .lead }.count) lead", systemImage: "person.2")
                    Spacer()
                    Label("\(store.waitingCount) menunggu", systemImage: "clock")
                }
                .font(.footnote)
                .foregroundStyle(ProppaneTheme.inkSoft)
            }
        }
    }

    private var queue: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Antrian hari ini")
                .font(.headline)
                .foregroundStyle(ProppaneTheme.ink)

            ForEach(store.captures.prefix(3)) { item in
                NavigationLink(value: item) {
                    CaptureRow(item: item)
                }
                .buttonStyle(.plain)
            }
        }
        .navigationDestination(for: CaptureItem.self) { item in
            CaptureDetailView(item: item)
        }
    }
}
