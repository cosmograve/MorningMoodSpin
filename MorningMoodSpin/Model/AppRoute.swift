import Foundation

enum AppRoute: Hashable {
    case actionLibrary
    case customAction
    case ritualTimer(RitualRunResult)
    case ritualReflection(RitualRunResult)
    case workoutPlayer(WorkoutLevel)
}
