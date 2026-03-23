import Foundation

struct RitualSession: Identifiable, Hashable, Codable {
    let id: UUID
    let date: Date
    let totalMinutes: Int
    let moodScore: Int
    let note: String
    let actions: [RitualAction]

    init(
        id: UUID = UUID(),
        date: Date,
        totalMinutes: Int,
        moodScore: Int,
        note: String,
        actions: [RitualAction]
    ) {
        self.id = id
        self.date = date
        self.totalMinutes = totalMinutes
        self.moodScore = moodScore
        self.note = note
        self.actions = actions
    }
}
