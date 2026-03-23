import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @StateObject private var appStore = AppStore()
    @StateObject private var router = AppRouter()

    var body: some View {
        MainNavigationView()
            .environmentObject(appStore)
            .environmentObject(router)
            .task {
                appStore.attach(modelContext: modelContext)
            }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: AppStoreRecord.self, inMemory: true)
}
