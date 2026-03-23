import SwiftUI

struct DragHandleView: View {
    var body: some View {
        VStack(spacing: 3) {
            dotRow
            dotRow
            dotRow
        }
        .frame(width: 10, height: 20)
        .foregroundStyle(AppColors.textSecondary.opacity(0.55))
        .accessibilityHidden(true)
    }

    private var dotRow: some View {
        HStack(spacing: 3) {
            dot
            dot
        }
    }

    private var dot: some View {
        Circle()
            .frame(width: 2.6, height: 2.6)
    }
}

