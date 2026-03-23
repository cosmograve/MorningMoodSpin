import SwiftUI
import Charts

struct MorningMoodChartCard: View {
    let sessions: [RitualSession]
    let period: StatsPeriod

    private var dayPoints: [MoodDayPoint] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: sessions) { session in
            calendar.startOfDay(for: session.date)
        }

        return grouped
            .map { day, daySessions in
                MoodDayPoint(
                    day: day,
                    mood: daySessions.map(\.moodScore).max() ?? 1
                )
            }
            .sorted(by: { $0.day < $1.day })
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Morning Mood")
                .font(.sfPro(20, .bold))
                .foregroundStyle(AppColors.textPrimary)

            Chart(dayPoints) { point in
                LineMark(
                    x: .value("Date", point.day, unit: .day),
                    y: .value("Mood", point.mood)
                )
                .interpolationMethod(.linear)
                .foregroundStyle(AppColors.chartBlue)

                PointMark(
                    x: .value("Date", point.day, unit: .day),
                    y: .value("Mood", point.mood)
                )
                .symbolSize(24)
                .foregroundStyle(AppColors.chartBlue)
            }
            .chartYScale(domain: 1...10)
            .chartYAxis {
                AxisMarks(position: .trailing, values: [1, 3, 5, 7, 10])
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .day, count: period.axisStrideDays(for: sessions))) { value in
                    AxisGridLine(stroke: StrokeStyle(lineWidth: 0.5, dash: [2]))
                        .foregroundStyle(Color.clear)
                    AxisTick()
                    AxisValueLabel(format: period.axisLabelFormat)
                }
            }
            .animation(nil, value: period)
            .frame(height: 142)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.white.opacity(0.58))
        )
    }
}

private struct MoodDayPoint: Identifiable {
    let day: Date
    let mood: Int

    var id: Date { day }
}
