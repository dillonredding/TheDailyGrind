import SwiftUI

@main
struct TheDailyGrindApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: CoffeeBean.self)
    }
}
