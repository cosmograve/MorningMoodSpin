import SwiftUI
import Charts

struct RitualTimeChartCard: View {
    let sessions: [RitualSession]
    let period: StatsPeriod

    private var daySummaries: [RitualDaySummary] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: sessions) { session in
            calendar.startOfDay(for: session.date)
        }

        return grouped
            .map { day, daySessions in
                let totalMinutes = daySessions.reduce(0) { $0 + $1.totalMinutes }
                let averageMood = Double(daySessions.reduce(0) { $0 + $1.moodScore }) / Double(daySessions.count)
                return RitualDaySummary(
                    day: day,
                    totalMinutes: totalMinutes,
                    averageMood: Int(averageMood.rounded())
                )
            }
            .sorted(by: { $0.day < $1.day })
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Ritual Time by Day")
                .font(.sfPro(20, .bold))
                .foregroundStyle(AppColors.textPrimary)

            Chart(daySummaries) { day in
                BarMark(
                    x: .value("Date", day.day, unit: .day),
                    y: .value("Minutes", day.totalMinutes),
                    width: .fixed(14)
                )
                .foregroundStyle(MoodScale.chartColor(for: day.averageMood))
                .cornerRadius(4)
            }
            .chartYAxis {
                AxisMarks(position: .trailing) { value in
                    AxisGridLine()
                    AxisTick()
                    AxisValueLabel {
                        if let minutes = value.as(Double.self) {
                            Text("\(Int(minutes))m")
                                .font(.sfPro(11, .regular))
                        }
                    }
                }
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .day, count: period.axisStrideDays(for: sessions))) { value in
                    AxisGridLine(stroke: StrokeStyle(lineWidth: 0.5, dash: [2]))
                        .foregroundStyle(Color.clear)
                    AxisTick()
                    AxisValueLabel {
                        if let date = value.as(Date.self) {
                            Text(date.formatted(period.axisLabelFormat))
                                .font(.sfPro(10, .regular))
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                        }
                    }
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

private struct RitualDaySummary: Identifiable {
    let day: Date
    let totalMinutes: Int
    let averageMood: Int

    var id: Date { day }
}
