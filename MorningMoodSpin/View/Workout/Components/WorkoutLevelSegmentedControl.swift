import SwiftUI

struct WorkoutLevelSegmentedControl: View {
    @Binding var selectedLevel: WorkoutLevel
    @Namespace private var segmentAnimation

    var body: some View {
        HStack(spacing: 0) {
            ForEach(WorkoutLevel.allCases) { level in
                Button {
                    withAnimation(.snappy(duration: 0.35, extraBounce: 0.1)) {
                        selectedLevel = level
                    }
                } label: {
                    HStack(spacing: 4) {
                        Text(level.emoji)
                            .font(.system(size: 20))

                        Text(level.title)
                            .font(.sfPro(13, .regular))
                    }
                    .foregroundStyle(selectedLevel == level ? Color.white : AppColors.textPrimary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 32)
                    .background {
                        if selectedLevel == level {
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .fill(AppColors.tabBarSelected)
                                .matchedGeometryEffect(id: "workoutSegmentActive", in: segmentAnimation)
                        }
                    }
                }
                .buttonStyle(.plain)
                .zIndex(selectedLevel == level ? 1 : 0)

                if level != WorkoutLevel.allCases.last {
                    Rectangle()
                        .fill(AppColors.segmentedDivider)
                        .frame(width: 1, height: 18)
                }
            }
        }
        .padding(4)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(AppColors.segmentedBackground)
        )
    }
}
