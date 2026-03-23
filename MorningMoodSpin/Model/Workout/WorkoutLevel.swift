import Foundation

enum WorkoutLevel: String, CaseIterable, Identifiable {
    case beginner
    case medium
    case advanced

    var id: String { rawValue }

    var title: String {
        switch self {
        case .beginner:
            return "Beginner"
        case .medium:
            return "Medium"
        case .advanced:
            return "Advanced"
        }
    }

    var emoji: String {
        switch self {
        case .beginner:
            return "🌱"
        case .medium:
            return "⚡"
        case .advanced:
            return "🔥"
        }
    }

    var durationText: String {
        switch self {
        case .beginner:
            return "~3 min"
        case .medium:
            return "~4 min"
        case .advanced:
            return "~5 min"
        }
    }

    var exercises: [WorkoutExercise] {
        switch self {
        case .beginner:
            return [
                WorkoutExercise(emoji: "🙆", title: "Reach Up", description: "Stand, hands up, reach for the ceiling"),
                WorkoutExercise(emoji: "🔄", title: "Shoulder Rotations", description: "Circular movements of shoulders back and forward"),
                WorkoutExercise(emoji: "🗿", title: "Head Tilts", description: "Slow tilts right-left, forward-back"),
                WorkoutExercise(emoji: "🌀", title: "Torso Twists", description: "Standing, hands on waist, smooth turns left-right"),
                WorkoutExercise(emoji: "🦵", title: "Knee Lifts", description: "Alternating knee lifts to chest at calm pace"),
                WorkoutExercise(emoji: "🌬️", title: "Deep Inhale-Exhale", description: "Arms through sides up on inhale, down on exhale")
            ]
        case .medium:
            return [
                WorkoutExercise(emoji: "🤸", title: "Jumping Jack (slow)", description: "Legs apart-together, arms through sides up"),
                WorkoutExercise(emoji: "🪑", title: "Squats (no weight)", description: "Straight back, pelvis back, knees behind toes"),
                WorkoutExercise(emoji: "🧱", title: "Wall Push-ups", description: "Face wall, push-ups with palm support"),
                WorkoutExercise(emoji: "🧱", title: "Plank on Knees", description: "Support on knees and elbows, body in line, 30 sec"),
                WorkoutExercise(emoji: "🚶", title: "Lunges in Place", description: "Alternating step forward with knee bend"),
                WorkoutExercise(emoji: "🌀", title: "Hip Rotations", description: "Circular hip movements clockwise and counter"),
                WorkoutExercise(emoji: "🥊", title: "Boxing in Place", description: "Light punches forward at medium pace"),
                WorkoutExercise(emoji: "🙇", title: "Forward Stretch", description: "Bend to straight legs, reach hands to feet")
            ]
        case .advanced:
            return [
                WorkoutExercise(emoji: "⚡", title: "Burpees (simplified)", description: "Squat → plank → return → jump (no push-up)"),
                WorkoutExercise(emoji: "🦘", title: "Jump Squats", description: "Squat + explosive jump up"),
                WorkoutExercise(emoji: "💪", title: "Classic Push-ups", description: "On palms and toes, back in line"),
                WorkoutExercise(emoji: "🧱", title: "Classic Plank", description: "On palms and toes, body in line, 30 sec"),
                WorkoutExercise(emoji: "🏃", title: "Mountain Climber", description: "In plank position alternately pull knees to chest"),
                WorkoutExercise(emoji: "🦵", title: "Jump Lunges", description: "Switch legs in lunge with jump"),
                WorkoutExercise(emoji: "🧗", title: "Side Climber", description: "In plank, knee to elbow on same side"),
                WorkoutExercise(emoji: "🚴", title: "Bicycle Crunches", description: "Lying on back, elbow to opposite knee"),
                WorkoutExercise(emoji: "🏃", title: "High Knee Running", description: "Knees to chest, fast pace"),
                WorkoutExercise(emoji: "🧘", title: "Finishing Stretch", description: "Deep inhale, stretch, slow exhale")
            ]
        }
    }
}
