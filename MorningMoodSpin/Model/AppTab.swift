import Foundation

enum AppTab: String, CaseIterable, Identifiable {
    case ritual
    case workout
    case stats

    var id: String { rawValue }

    var title: String {
        switch self {
        case .ritual:
            return "Ritual"
        case .workout:
            return "Workout"
        case .stats:
            return "Stats"
        }
    }

    var navigationTitle: String {
        switch self {
        case .ritual:
            return "Morning Ritual"
        case .workout:
            return "Quick Workout"
        case .stats:
            return "Statistics"
        }
    }

    var emoji: String {
        switch self {
        case .ritual:
            return "🌅"
        case .workout:
            return "⚡"
        case .stats:
            return "📊"
        }
    }
}
