import SwiftUI

struct PlaceholderTabView: View {
    let tab: AppTab

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(tab.navigationTitle)
                .font(.sfPro(30, .bold))
                .foregroundStyle(AppColors.textPrimary)

            Text("Экран в работе. Подключим контент по ТЗ на следующем шаге.")
                .font(.sfPro(16, .regular))
                .foregroundStyle(AppColors.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .padding(.horizontal, 24)
        .padding(.top, 24)
    }
}
