import SwiftUI

struct QuickWorkoutView: View {
    @EnvironmentObject private var router: AppRouter
    @State private var selectedLevel: WorkoutLevel = .beginner

    private var exercises: [WorkoutExercise] {
        selectedLevel.exercises
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 16) {
                WorkoutLevelSegmentedControl(selectedLevel: $selectedLevel)
                WorkoutSummaryCard(level: selectedLevel)

                Text("Exercises (30 sec each)")
                    .font(.sfPro(16, .semibold))
                    .foregroundStyle(AppColors.textPrimary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                WorkoutExerciseList(exercises: exercises)

                Button {
                    router.push(.workoutPlayer(selectedLevel))
                } label: {
                    Text("Start Workout")
                        .font(.sfPro(16, .bold))
                        .foregroundStyle(Color.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(AppColors.tabBarSelected)
                        )
                }
                .buttonStyle(.plain)
                .padding(.top, 8)
            }
            .padding(.top, 10)
            .padding(.horizontal, 22)
            .padding(.bottom, 102)
        }
    }
}

#Preview("Quick Workout") {
    NavigationStack {
        QuickWorkoutView()
            .background(AppColors.background)
            .navigationBarTitleDisplayMode(.inline)
            .environmentObject(AppRouter())
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Quick Workout")
                        .font(.sfPro(16, .semibold))
                        .foregroundStyle(AppColors.textPrimary)
                }
            }
    }
}
