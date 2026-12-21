import SwiftUI

struct CaptureDetailView: View {
    let item: CaptureItem

    var body: some View {
        ZStack {
            CrystalBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    ContentCard {
                        VStack(alignment: .leading, spacing: 10) {
                            Label(item.kind.rawValue, systemImage: item.kind.symbol)
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(ProppaneTheme.teal)
                            Text(item.title)
                                .font(.title2.weight(.semibold))
                            Text(item.detail)
                                .foregroundStyle(ProppaneTheme.inkSoft)
                            StatusChip(status: item.status)
                            if let amount = item.amount {
                                Text(MoneyFormat.idr(amount))
                                    .font(.title.weight(.semibold))
                                    .foregroundStyle(ProppaneTheme.teal)
                            }
                        }
                    }

                    ContentCard {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Catatan panel")
                                .font(.headline)
                            Text("Meter contoh di layar ini ilustrasi. Setiap kirim masih butuh klik pemilik.")
                                .foregroundStyle(ProppaneTheme.inkSoft)
                        }
                    }
                }
                .padding(20)
            }
        }
        .navigationTitle(item.room == "—" ? "Lead" : "Kamar \(item.room)")
        .navigationBarTitleDisplayMode(.inline)
    }
}
