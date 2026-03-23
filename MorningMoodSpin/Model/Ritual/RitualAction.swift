import Foundation

struct RitualAction: Identifiable, Hashable, Codable {
    let id: UUID
    var title: String
    var subtitle: String
    var durationMinutes: Int
    var emoji: String
    var isCustom: Bool

    init(
        id: UUID = UUID(),
        title: String,
        subtitle: String,
        durationMinutes: Int,
        emoji: String,
        isCustom: Bool = false
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.durationMinutes = durationMinutes
        self.emoji = emoji
        self.isCustom = isCustom
    }
}
