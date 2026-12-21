import SwiftUI

struct RulesView: View {
    @Environment(CaptureStore.self) private var store

    var body: some View {
        ZStack {
            CrystalBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    ContentCard {
                        Toggle(isOn: Bindable(store).observeOnly) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Mode observe")
                                    .font(.headline)
                                Text("Merekam dulu. Tidak ada kiriman otomatis.")
                                    .font(.subheadline)
                                    .foregroundStyle(ProppaneTheme.inkSoft)
                            }
                        }
                        .tint(ProppaneTheme.teal)
                        .frame(minHeight: 44)
                    }

                    ForEach(store.rules) { rule in
                        ContentCard {
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Text(rule.name)
                                        .font(.headline)
                                    Spacer()
                                    Text(rule.mode)
                                        .font(.caption.weight(.semibold))
                                        .foregroundStyle(ProppaneTheme.teal)
                                }
                                Text(rule.summary)
                                    .font(.subheadline)
                                    .foregroundStyle(ProppaneTheme.inkSoft)
                            }
                        }
                    }

                    ContentCard {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Jujur dulu")
                                .font(.headline)
                            Text("Belum kirim template di luar jendela 24 jam WhatsApp. Produksi publik butuh auth panel.")
                                .font(.subheadline)
                                .foregroundStyle(ProppaneTheme.inkSoft)
                        }
                    }
                }
                .padding(20)
            }
        }
        .navigationTitle("Aturan")
    }
}
