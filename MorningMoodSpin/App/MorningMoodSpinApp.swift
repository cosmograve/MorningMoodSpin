import SwiftUI
import SwiftData

@main
struct MorningMoodSpinApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: AppStoreRecord.self)
    }
}
