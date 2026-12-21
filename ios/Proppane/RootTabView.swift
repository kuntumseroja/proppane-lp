import SwiftUI

enum AppTab: Hashable {
    case today
    case decisions
    case captures
    case rules
}

struct RootTabView: View {
    @Environment(CaptureStore.self) private var store
    @State private var tab: AppTab = .today

    var body: some View {
        TabView(selection: $tab) {
            Tab("Hari ini", systemImage: "sun.max", value: .today) {
                NavigationStack {
                    TodayView()
                }
            }

            Tab("Keputusan", systemImage: "checkmark.seal", value: .decisions) {
                NavigationStack {
                    DecisionsView()
                }
            }
            .badge(store.waitingCount)

            Tab("Tangkapan", systemImage: "tray.full", value: .captures) {
                NavigationStack {
                    CapturesView()
                }
            }

            Tab("Aturan", systemImage: "slider.horizontal.3", value: .rules) {
                NavigationStack {
                    RulesView()
                }
            }
        }
    }
}
