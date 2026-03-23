import SwiftUI

struct ActionLibraryView: View {
    @EnvironmentObject private var store: AppStore
    @EnvironmentObject private var router: AppRouter

    @State private var searchText = ""

    private var filteredActions: [RitualAction] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return store.actionLibrary }

        return store.actionLibrary.filter {
            $0.title.localizedCaseInsensitiveContains(query)
            || $0.subtitle.localizedCaseInsensitiveContains(query)
        }
    }

    var body: some View {
        VStack(spacing: 12) {
            searchField

            ScrollView(showsIndicators: false) {
                VStack(spacing: 8) {
                    ForEach(filteredActions) { action in
                        let isSelected = store.isSelectedInPlan(action)

                        Button {
                            store.toggleActionInPlan(action)
                        } label: {
                            RitualActionRow(
                                action: action,
                                isHighlighted: isSelected,
                                trailingSymbol: isSelected ? "xmark" : "plus"
                            ) {
                                store.toggleActionInPlan(action)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.bottom, 94)
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
        .background(AppColors.background)
        .navigationTitle("Action Library")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    router.pop()
                } label: {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(AppColors.textPrimary)
                }
            }
        }
        .safeAreaInset(edge: .bottom) {
            Button {
                router.push(.customAction)
            } label: {
                Text("Create Custom Action")
                    .font(.sfPro(16, .bold))
                    .foregroundStyle(AppColors.textPrimary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(AppColors.buttonPrimary)
                    )
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 16)
            .padding(.bottom, 12)
            .background(Color.clear)
        }
    }

    private var searchField: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(AppColors.textSecondary)

            TextField("Search actions", text: $searchText)
                .font(.sfPro(14, .regular))
                .textInputAutocapitalization(.sentences)
                .autocorrectionDisabled()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(Color.white.opacity(0.58))
        )
    }
}

#Preview {
    ActionLibraryView()
        .environmentObject(AppStore())
        .environmentObject(AppRouter())
}
