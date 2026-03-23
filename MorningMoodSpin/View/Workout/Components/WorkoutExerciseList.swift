import SwiftUI

struct WorkoutExerciseList: View {
    let exercises: [WorkoutExercise]

    var body: some View {
        VStack(spacing: 14) {
            ForEach(exercises.indices, id: \.self) { index in
                let exercise = exercises[index]

                HStack(alignment: .top, spacing: 12) {
                    Text("\(index + 1)")
                        .font(.sfPro(12, .bold))
                        .foregroundStyle(Color.white)
                        .frame(width: 30, height: 30)
                        .background(
                            Circle()
                                .fill(AppColors.tabBarSelected)
                        )

                    VStack(alignment: .leading, spacing: 2) {
                        HStack(spacing: 6) {
                            Text(exercise.emoji)
                            Text(exercise.title)
                                .font(.sfPro(13, .semibold))
                                .foregroundStyle(AppColors.textPrimary)
                        }

                        Text(exercise.description)
                            .font(.sfPro(10, .regular))
                            .foregroundStyle(AppColors.textSecondary.opacity(0.78))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color.white.opacity(0.58))
        )
    }
}
