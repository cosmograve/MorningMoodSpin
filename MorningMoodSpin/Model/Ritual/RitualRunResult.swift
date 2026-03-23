import Foundation

struct RitualRunResult: Identifiable, Hashable {
    let id = UUID()
    let actions: [RitualAction]
    let totalMinutes: Int
}
