import Foundation
import Combine
import SwiftData

@MainActor
final class AppStore: ObservableObject {
    @Published var actionLibrary: [RitualAction]
    @Published var ritualPlan: [RitualAction]
    @Published var sessions: [RitualSession]

    private var modelContext: ModelContext?
    private var storageRecord: AppStoreRecord?
    private var didLoadPersistentState = false
    private let storageKey = "main"
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    init() {
        self.actionLibrary = Self.defaultActions
        self.ritualPlan = []
        self.sessions = []
    }

    func attach(modelContext: ModelContext) {
        self.modelContext = modelContext
        guard !didLoadPersistentState else { return }
        loadPersistentState()
    }

    var totalRitualMinutes: Int {
        ritualPlan.reduce(0) { $0 + $1.durationMinutes }
    }

    func isSelectedInPlan(_ action: RitualAction) -> Bool {
        ritualPlan.contains(where: { $0.id == action.id })
    }

    func toggleActionInPlan(_ action: RitualAction) {
        if let index = ritualPlan.firstIndex(where: { $0.id == action.id }) {
            ritualPlan.remove(at: index)
            persistState()
            return
        }

        ritualPlan.append(action)
        persistState()
    }

    func removeActionFromPlan(_ action: RitualAction) {
        ritualPlan.removeAll { $0.id == action.id }
        persistState()
    }

    func moveRitualAction(from source: Int, to destination: Int) {
        guard ritualPlan.indices.contains(source), ritualPlan.indices.contains(destination), source != destination else {
            return
        }

        var updated = ritualPlan
        let moved = updated.remove(at: source)
        let targetIndex = destination > source ? destination - 1 : destination
        updated.insert(moved, at: max(0, min(targetIndex, updated.count)))
        ritualPlan = updated
        persistState()
    }

    func moveRitualAction(draggedID: UUID, targetID: UUID) {
        guard
            let source = ritualPlan.firstIndex(where: { $0.id == draggedID }),
            let destination = ritualPlan.firstIndex(where: { $0.id == targetID }),
            source != destination
        else {
            return
        }

        moveRitualAction(from: source, to: destination)
    }

    func addCustomAction(title: String, emoji: String, durationMinutes: Int) {
        let cleanTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanTitle.isEmpty else { return }

        let action = RitualAction(
            title: cleanTitle,
            subtitle: "Custom action",
            durationMinutes: min(max(durationMinutes, 1), 15),
            emoji: emoji,
            isCustom: true
        )

        actionLibrary.append(action)
        ritualPlan.append(action)
        persistState()
    }

    func saveSession(result: RitualRunResult, moodScore: Int, note: String) {
        let session = RitualSession(
            date: Date(),
            totalMinutes: result.totalMinutes,
            moodScore: min(max(moodScore, 1), 10),
            note: note.trimmingCharacters(in: .whitespacesAndNewlines),
            actions: result.actions
        )

        sessions.insert(session, at: 0)
        persistState()
    }

    private func loadPersistentState() {
        guard let modelContext else { return }
        didLoadPersistentState = true

        do {
            let descriptor = FetchDescriptor<AppStoreRecord>()
            let records = try modelContext.fetch(descriptor)

            if let existing = records.first(where: { $0.key == storageKey }) {
                storageRecord = existing

                if let snapshot = try? decoder.decode(AppStoreSnapshot.self, from: existing.payload) {
                    actionLibrary = snapshot.actionLibrary
                    ritualPlan = snapshot.ritualPlan
                    sessions = snapshot.sessions.sorted(by: { $0.date > $1.date }).map {
                        RitualSession(
                            id: $0.id,
                            date: $0.date,
                            totalMinutes: max(1, $0.totalMinutes),
                            moodScore: min(max($0.moodScore, 1), 10),
                            note: $0.note,
                            actions: $0.actions
                        )
                    }
                    return
                }
            }
        } catch {
            print("Failed to load SwiftData state: \(error)")
        }

        persistState()
    }

    private func persistState() {
        guard let modelContext else { return }

        let snapshot = AppStoreSnapshot(
            actionLibrary: actionLibrary,
            ritualPlan: ritualPlan,
            sessions: sessions
        )

        guard let payload = try? encoder.encode(snapshot) else { return }

        if let storageRecord {
            storageRecord.payload = payload
            storageRecord.updatedAt = Date()
        } else {
            let newRecord = AppStoreRecord(key: storageKey, payload: payload, updatedAt: Date())
            modelContext.insert(newRecord)
            storageRecord = newRecord
        }

        do {
            try modelContext.save()
        } catch {
            print("Failed to save SwiftData state: \(error)")
        }
    }

    private struct AppStoreSnapshot: Codable {
        let actionLibrary: [RitualAction]
        let ritualPlan: [RitualAction]
        let sessions: [RitualSession]
    }

    static let defaultActions: [RitualAction] = [
        RitualAction(title: "Drink Water", subtitle: "Glass of warm water on an empty stomach", durationMinutes: 2, emoji: "💧"),
        RitualAction(title: "5 Minutes Breathing", subtitle: "Deep breathing 4-7-8 or box", durationMinutes: 5, emoji: "🌬️"),
        RitualAction(title: "Light Exercise", subtitle: "5-7 simple full-body exercises", durationMinutes: 7, emoji: "🤸"),
        RitualAction(title: "Plan the Day", subtitle: "Write down 3 main tasks for the day", durationMinutes: 3, emoji: "📋"),
        RitualAction(title: "Washing & Care", subtitle: "Face cleansing, cream, basic care", durationMinutes: 5, emoji: "🧴"),
        RitualAction(title: "Read 5 Pages", subtitle: "Motivational or professional book", durationMinutes: 5, emoji: "📖"),
        RitualAction(title: "Affirmations", subtitle: "Say 3 intentions for the day", durationMinutes: 2, emoji: "✨"),
        RitualAction(title: "Neck & Back Stretch", subtitle: "Release tension after sleep", durationMinutes: 3, emoji: "🧘"),
        RitualAction(title: "Message Loved One", subtitle: "Write “Good morning” or a compliment", durationMinutes: 2, emoji: "💬"),
        RitualAction(title: "Gratitude (3 items)", subtitle: "Mentally or in notes, be grateful for 3 things", durationMinutes: 2, emoji: "🙏")
    ]
}
