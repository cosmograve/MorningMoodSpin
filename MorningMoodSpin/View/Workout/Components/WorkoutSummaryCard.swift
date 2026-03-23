import SwiftUI

struct WorkoutSummaryCard: View {
    let level: WorkoutLevel

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Duration")
                    .font(.sfPro(16, .regular))
                    .foregroundStyle(AppColors.textPrimary)

                Text(level.durationText)
                    .font(.sfPro(20, .semibold))
                    .foregroundStyle(AppColors.textPrimary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text("Exercises")
                    .font(.sfPro(16, .regular))
                    .foregroundStyle(AppColors.textPrimary)

                Text("\(level.exercises.count)")
                    .font(.sfPro(20, .semibold))
                    .foregroundStyle(AppColors.textPrimary)
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 16)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(AppColors.cardBackground)
        )
    }
}
