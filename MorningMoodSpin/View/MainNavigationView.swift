import SwiftUI
import SwiftData

struct MainNavigationView: View {
    @EnvironmentObject private var router: AppRouter
    @State private var selectedTab: AppTab = .workout
    @Namespace private var tabAnimation

    var body: some View {
        NavigationStack(path: $router.path) {
            ZStack(alignment: .bottom) {
                AppColors.background
                    .ignoresSafeArea()

                MainTabContentView(tab: selectedTab)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)

                if router.path.isEmpty {
                    CustomTabBar(selectedTab: $selectedTab, animation: tabAnimation)
                        .padding(.horizontal, 52)
                        .padding(.bottom, 14)
                }
            }
            .toolbarBackground(AppColors.background, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .actionLibrary:
                    ActionLibraryView()
                case .customAction:
                    CustomActionCreatorView()
                case .ritualTimer(let run):
                    RitualTimerView(run: run)
                case .ritualReflection(let run):
                    RitualReflectionView(result: run)
                case .workoutPlayer(let level):
                    WorkoutPlayerView(level: level)
                }
            }
        }
    }
}

#Preview {
    MainNavigationView()
        .environmentObject(AppStore())
        .environmentObject(AppRouter())
        .modelContainer(for: AppStoreRecord.self, inMemory: true)
}
