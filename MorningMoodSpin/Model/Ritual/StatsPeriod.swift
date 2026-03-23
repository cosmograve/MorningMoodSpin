import Foundation

enum StatsPeriod: String, CaseIterable, Identifiable {
    case week
    case month
    case allTime

    var id: String { rawValue }

    var title: String {
        switch self {
        case .week:
            return "Week"
        case .month:
            return "Month"
        case .allTime:
            return "All Time"
        }
    }

    func axisStrideDays(
        for sessions: [RitualSession],
        calendar: Calendar = .current
    ) -> Int {
        let daySpan: Int = {
            guard
                let minDate = sessions.min(by: { $0.date < $1.date })?.date,
                let maxDate = sessions.max(by: { $0.date < $1.date })?.date
            else {
                return 1
            }

            let start = calendar.startOfDay(for: minDate)
            let end = calendar.startOfDay(for: maxDate)
            return max((calendar.dateComponents([.day], from: start, to: end).day ?? 0) + 1, 1)
        }()

        switch self {
        case .week:
            return 1
        case .month:
            if daySpan <= 10 { return 1 }
            if daySpan <= 20 { return 2 }
            return 3
        case .allTime:
            if daySpan <= 10 { return 1 }
            if daySpan <= 40 { return 4 }
            if daySpan <= 120 { return 14 }
            return 30
        }
    }

    var axisLabelFormat: Date.FormatStyle {
        switch self {
        case .week:
            return .dateTime.weekday(.abbreviated)
        case .month:
            return .dateTime.day()
        case .allTime:
            return .dateTime.day().month(.abbreviated)
        }
    }
}
