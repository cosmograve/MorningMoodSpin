import SwiftUI

struct StatsPeriodSegmentedControl: View {
    @Binding var selectedPeriod: StatsPeriod
    @Namespace private var segmentAnimation

    var body: some View {
        HStack(spacing: 0) {
            ForEach(StatsPeriod.allCases) { period in
                Button {
                    withAnimation(.snappy(duration: 0.35, extraBounce: 0.1)) {
                        selectedPeriod = period
                    }
                } label: {
                    Text(period.title)
                        .font(.sfPro(13, .regular))
                        .foregroundStyle(selectedPeriod == period ? Color.white : AppColors.textPrimary)
                        .frame(maxWidth: .infinity)
                        .frame(height: 32)
                        .background {
                            if selectedPeriod == period {
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .fill(AppColors.tabBarSelected)
                                    .matchedGeometryEffect(id: "statsPeriodActive", in: segmentAnimation)
                            }
                        }
                }
                .buttonStyle(.plain)
                .zIndex(selectedPeriod == period ? 1 : 0)

                if period != StatsPeriod.allCases.last {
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
