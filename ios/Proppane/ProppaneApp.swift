import SwiftUI

@main
struct ProppaneApp: App {
    @State private var store = CaptureStore()

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environment(store)
                .tint(ProppaneTheme.teal)
        }
    }
}
