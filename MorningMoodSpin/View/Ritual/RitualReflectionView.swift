import SwiftUI

struct RitualReflectionView: View {
    let result: RitualRunResult

    @EnvironmentObject private var store: AppStore
    @EnvironmentObject private var router: AppRouter

    @State private var moodScore: Double = 1
    @State private var note = ""

    private var moodInt: Int {
        Int(moodScore)
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 14) {
                Text("How do you feel?")
                    .font(.sfPro(16, .semibold))
                    .foregroundStyle(AppColors.textPrimary)

                Text("You spent \(result.totalMinutes) minutes on yourself")
                    .font(.sfPro(16, .semibold))
                    .foregroundStyle(AppColors.tabBarSelected)

                moodCard

                Text("How do you feel? (optional)")
                    .font(.sfPro(16, .semibold))
                    .foregroundStyle(AppColors.textPrimary)

                TextField("I feel energized and ready for the day...", text: $note, axis: .vertical)
                    .font(.sfPro(14, .regular))
                    .lineLimit(3, reservesSpace: true)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(Color.white.opacity(0.58))
                    )

                Text("Your ritual today")
                    .font(.sfPro(16, .semibold))
                    .foregroundStyle(AppColors.textPrimary)

                VStack(spacing: 8) {
                    ForEach(result.actions) { action in
                        RitualActionRow(action: action, style: .compact, trailingSymbol: nil, trailingAction: nil)
                    }
                }

                Spacer(minLength: 8)

                Button {
                    store.saveSession(result: result, moodScore: moodInt, note: note)
                    router.popToRoot()
                } label: {
                    Text("Save & Continue")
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
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 102)
        }
        .background(AppColors.background)
        .navigationBarBackButtonHidden(true)
    }

    private var moodCard: some View {
        VStack(spacing: 8) {
            Text(MoodScale.emoji(for: moodInt))
                .font(.system(size: 58))

            Text("\(moodInt)/10")
                .font(.sfPro(16, .bold))
                .foregroundStyle(AppColors.tabBarSelected)

            Slider(value: $moodScore, in: 1...10, step: 1)
                .tint(AppColors.sliderFill)

            HStack {
                Text("Low")
                Spacer()
                Text("High")
            }
            .font(.sfPro(10, .regular))
            .foregroundStyle(AppColors.textSecondary.opacity(0.65))
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color.white.opacity(0.58))
        )
    }
}

#Preview {
    NavigationStack {
        RitualReflectionView(
            result: RitualRunResult(actions: AppStore.defaultActions.prefix(3).map { $0 }, totalMinutes: 10)
        )
        .environmentObject(AppStore())
        .environmentObject(AppRouter())
    }
}
