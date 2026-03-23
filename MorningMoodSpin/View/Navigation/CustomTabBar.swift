import SwiftUI

struct CustomTabBar: View {
    @Binding var selectedTab: AppTab
    let animation: Namespace.ID

    var body: some View {
        HStack(spacing: 6) {
            ForEach(AppTab.allCases) { tab in
                Button {
                    withAnimation(.snappy(duration: 0.35, extraBounce: 0.1)) {
                        selectedTab = tab
                    }
                } label: {
                    VStack(spacing: 4) {
                        Text(tab.emoji)
                            .font(.system(size: 15))
                            .lineLimit(1)

                        Text(tab.title)
                            .font(.sfPro(12, .semibold))
                            .lineLimit(1)
                    }
                    .foregroundStyle(selectedTab == tab ? Color.white : AppColors.textPrimary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 44)
                    .background {
                        if selectedTab == tab {
                            Capsule()
                                .fill(AppColors.tabBarSelected)
                                .matchedGeometryEffect(id: "activeTab", in: animation)
                        }
                    }
                }
                .buttonStyle(.plain)
                .contentShape(Capsule())
            }
        }
        .padding(.horizontal, 5)
        .padding(.vertical, 5)
        .frame(height: 54)
        .background {
            ZStack {
                Capsule()
                    .fill(Color.white.opacity(0.28))
                    .offset(x: -0.5, y: -0.5)

                Capsule()
                    .fill(.ultraThinMaterial)
                    .overlay(
                        Capsule()
                            .fill(Color.white.opacity(0.14))
                    )
            }
        }
        .overlay(
            Capsule()
                .stroke(Color.white.opacity(0.45), lineWidth: 0.8)
        )
        .overlay(
            Capsule()
                .stroke(Color.black.opacity(0.08), lineWidth: 0.8)
        )
        .shadow(color: Color.black.opacity(0.1), radius: 16, x: 0, y: 10)
    }
}
