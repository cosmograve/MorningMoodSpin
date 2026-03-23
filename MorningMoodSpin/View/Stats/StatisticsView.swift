import SwiftUI

struct StatisticsView: View {
    @EnvironmentObject private var store: AppStore
    @State private var selectedPeriod: StatsPeriod = .week

    private var filteredSessions: [RitualSession] {
        let source = store.sessions.sorted(by: { $0.date < $1.date })

        switch selectedPeriod {
        case .allTime:
            return source
        case .week:
            guard let start = Calendar.current.date(byAdding: .day, value: -6, to: Date()) else {
                return source
            }
            return source.filter { $0.date >= start }
        case .month:
            guard let start = Calendar.current.date(byAdding: .day, value: -29, to: Date()) else {
                return source
            }
            return source.filter { $0.date >= start }
        }
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 12) {
                StatsPeriodSegmentedControl(selectedPeriod: $selectedPeriod)

                if filteredSessions.isEmpty {
                    emptyState
                } else {
                    MorningMoodChartCard(
                        sessions: filteredSessions,
                        period: selectedPeriod
                    )
                    RitualTimeChartCard(
                        sessions: filteredSessions,
                        period: selectedPeriod
                    )
                    StatisticsMetricsCard(sessions: filteredSessions)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 102)
        }
        .background(AppColors.background)
    }

    private var emptyState: some View {
        VStack(spacing: 8) {
            Spacer(minLength: 182)

            Text("No statistics yet")
                .font(.sfPro(20, .semibold))
                .foregroundStyle(AppColors.textPrimary)

            Text("Complete your first ritual to start tracking your progress and streaks.")
                .font(.sfPro(16, .regular))
                .foregroundStyle(AppColors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 20)

            Spacer(minLength: 200)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    let store = AppStore()
    store.sessions = [
        RitualSession(date: Calendar.current.date(byAdding: .day, value: -6, to: Date()) ?? Date(), totalMinutes: 10, moodScore: 3, note: "", actions: []),
        RitualSession(date: Calendar.current.date(byAdding: .day, value: -5, to: Date()) ?? Date(), totalMinutes: 18, moodScore: 6, note: "", actions: []),
        RitualSession(date: Calendar.current.date(byAdding: .day, value: -4, to: Date()) ?? Date(), totalMinutes: 16, moodScore: 5, note: "", actions: []),
        RitualSession(date: Calendar.current.date(byAdding: .day, value: -3, to: Date()) ?? Date(), totalMinutes: 21, moodScore: 8, note: "", actions: []),
        RitualSession(date: Calendar.current.date(byAdding: .day, value: -2, to: Date()) ?? Date(), totalMinutes: 24, moodScore: 10, note: "", actions: []),
        RitualSession(date: Calendar.current.date(byAdding: .day, value: -1, to: Date()) ?? Date(), totalMinutes: 19, moodScore: 8, note: "", actions: []),
        RitualSession(date: Date(), totalMinutes: 14, moodScore: 4, note: "", actions: [])
    ]

    return StatisticsView()
        .environmentObject(store)
}
