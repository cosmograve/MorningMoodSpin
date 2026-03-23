import SwiftUI

struct StatisticsMetricsCard: View {
    let sessions: [RitualSession]

    private var totalRituals: Int {
        sessions.count
    }

    private var averageDuration: Double {
        guard !sessions.isEmpty else { return 0 }
        return Double(sessions.map(\.totalMinutes).reduce(0, +)) / Double(sessions.count)
    }

    private var averageMood: Double {
        guard !sessions.isEmpty else { return 0 }
        return Double(sessions.map(\.moodScore).reduce(0, +)) / Double(sessions.count)
    }

    private var quickest: RitualSession? {
        sessions.min(by: { $0.totalMinutes < $1.totalMinutes })
    }

    private var longest: RitualSession? {
        sessions.max(by: { $0.totalMinutes < $1.totalMinutes })
    }

    private var bestMorning: RitualSession? {
        sessions.max(by: { $0.moodScore < $1.moodScore })
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Metrics")
                .font(.sfPro(20, .bold))
                .foregroundStyle(AppColors.textPrimary)

            metricRow("Total rituals", "\(totalRituals)")
            metricRow("Average duration", "\(Int(averageDuration.rounded())) min")

            if let quickest {
                metricRow(
                    "Quickest ritual",
                    "\(quickest.totalMinutes) min (\(Self.dayFormatter.string(from: quickest.date)))"
                )
            }

            if let longest {
                metricRow(
                    "Longest ritual",
                    "\(longest.totalMinutes) min (\(Self.dayFormatter.string(from: longest.date)))"
                )
            }

            metricRow("Average mood", String(format: "%.1f/10", averageMood))

            if let bestMorning {
                metricRow(
                    "Best morning",
                    "\(Self.dayFormatter.string(from: bestMorning.date)) (\(bestMorning.moodScore)/10)"
                )
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.white.opacity(0.58))
        )
    }

    private static let dayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return formatter
    }()

    private func metricRow(_ title: String, _ value: String) -> some View {
        HStack(alignment: .top) {
            Text(title)
                .font(.sfPro(14, .regular))
                .foregroundStyle(AppColors.textSecondary)

            Spacer(minLength: 8)

            Text(value)
                .font(.sfPro(14, .medium))
                .foregroundStyle(AppColors.textPrimary)
                .multilineTextAlignment(.trailing)
        }
    }
}
