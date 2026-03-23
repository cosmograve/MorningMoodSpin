import SwiftUI

struct RitualBuilderView: View {
    @EnvironmentObject private var store: AppStore
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        Group {
            if store.ritualPlan.isEmpty {
                emptyRitualLayout
            } else {
                filledRitualLayout
            }
        }
        .background(AppColors.background.ignoresSafeArea())
    }

    private var emptyRitualLayout: some View {
        VStack(spacing: 0) {
            Spacer(minLength: 0)

            emptyState
                .padding(.horizontal, 24)

            Spacer(minLength: 0)

            addActionButton
                .padding(.horizontal, 20)
                .padding(.bottom, 102)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
    }

    private var filledRitualLayout: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 12) {
                ritualPlanList
                addActionButton
                totalTimeCard
                startRitualButton
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 102)
        }
    }

    private var emptyState: some View {
        VStack(spacing: 6) {
            Text("No actions yet")
                .font(.sfPro(20, .semibold))
                .foregroundStyle(AppColors.textPrimary)

            Text("Add your first ritual step to start building your perfect morning routine.")
                .font(.sfPro(16, .regular))
                .foregroundStyle(AppColors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }

    private var ritualPlanList: some View {
        VStack(spacing: 8) {
            ForEach(store.ritualPlan) { action in
                RitualActionRow(
                    action: action,
                    style: .builder,
                    showsDragHandle: true,
                    trailingSymbol: "xmark"
                ) {
                    store.removeActionFromPlan(action)
                }
                .draggable(action.id.uuidString)
                .dropDestination(for: String.self) { items, _ in
                    guard
                        let raw = items.first,
                        let draggedID = UUID(uuidString: raw)
                    else {
                        return false
                    }

                    withAnimation(.snappy(duration: 0.3, extraBounce: 0.05)) {
                        store.moveRitualAction(draggedID: draggedID, targetID: action.id)
                    }
                    return true
                }
            }
        }
    }

    private var totalTimeCard: some View {
        VStack(spacing: 2) {
            Text("Total ritual time")
                .font(.sfPro(16, .regular))
                .foregroundStyle(AppColors.textSecondary)

            Text("~\(store.totalRitualMinutes) min")
                .font(.sfPro(20, .semibold))
                .foregroundStyle(AppColors.textPrimary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(AppColors.cardBackground)
        )
    }

    private var addActionButton: some View {
        Button {
            router.push(.actionLibrary)
        } label: {
            Text("+ Add Action")
                .font(.sfPro(16, .medium))
                .foregroundStyle(AppColors.tabBarSelected)
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .strokeBorder(Color(hex: "B2B9CA", opacity: 0.85), style: StrokeStyle(lineWidth: 1, dash: [3]))
                )
        }
        .buttonStyle(.plain)
    }

    private var startRitualButton: some View {
        Button {
            let run = RitualRunResult(actions: store.ritualPlan, totalMinutes: store.totalRitualMinutes)
            router.push(.ritualTimer(run))
        } label: {
            Text("Start Ritual")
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
    }
}

#Preview {
    RitualBuilderView()
        .environmentObject(AppStore())
        .environmentObject(AppRouter())
}
