import SwiftUI

struct MainTabContentView: View {
    let tab: AppTab

    @ViewBuilder
    private var tabContent: some View {
        switch tab {
        case .ritual:
            RitualBuilderView()
                .navigationTitle(AppTab.ritual.navigationTitle)
                .navigationBarTitleDisplayMode(.inline)
        case .workout:
            QuickWorkoutView()
                .navigationTitle(AppTab.workout.navigationTitle)
                .navigationBarTitleDisplayMode(.inline)
        case .stats:
            StatisticsView()
                .navigationTitle(AppTab.stats.navigationTitle)
                .navigationBarTitleDisplayMode(.inline)
        }
    }

    var body: some View {
        tabContent
            .animation(.snappy(duration: 0.35), value: tab)
    }
}
