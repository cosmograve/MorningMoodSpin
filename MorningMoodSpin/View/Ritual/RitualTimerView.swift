import SwiftUI
import Combine

struct RitualTimerView: View {
    let run: RitualRunResult

    @EnvironmentObject private var router: AppRouter

    @State private var currentIndex = 0
    @State private var currentRemaining: Int
    @State private var isPaused = false
    @State private var isCompleted = false

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    init(run: RitualRunResult) {
        self.run = run
        _currentRemaining = State(initialValue: max((run.actions.first?.durationMinutes ?? 0) * 60, 0))
    }

    private var stepText: String {
        guard !run.actions.isEmpty else { return "0/0" }
        return "\(min(currentIndex + 1, run.actions.count))/\(run.actions.count)"
    }

    private var totalRemainingSeconds: Int {
        guard !run.actions.isEmpty else { return 0 }

        let tail = run.actions.dropFirst(min(currentIndex + 1, run.actions.count))
        let tailSeconds = tail.reduce(0) { $0 + $1.durationMinutes * 60 }
        return max(currentRemaining + tailSeconds, 0)
    }

    private var timerTitle: String {
        let minutes = totalRemainingSeconds / 60
        let seconds = totalRemainingSeconds % 60
        return String(format: "%d:%02d", minutes, seconds)
    }

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            if isCompleted {
                completionView
            } else {
                activeTimerView
            }
        }
        .onReceive(timer) { _ in
            guard !isPaused, !isCompleted else { return }
            tick()
        }
        .navigationBarBackButtonHidden(true)
    }

    private var activeTimerView: some View {
        VStack(spacing: 0) {
            ZStack {
                Text("Morning Ritual")
                    .font(.sfPro(16, .semibold))
                    .foregroundStyle(AppColors.textPrimary)

                HStack {
                    Button {
                        router.pop()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(AppColors.textPrimary)
                            .frame(width: 36, height: 36)
                    }
                    .buttonStyle(.plain)

                    Spacer()

                    Text(stepText)
                        .font(.sfPro(16, .semibold))
                        .foregroundStyle(AppColors.tabBarSelected)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 6)

            Text(timerTitle)
                .font(.sfPro(96, .heavy))
                .foregroundStyle(AppColors.brandGradient)
                .minimumScaleFactor(0.6)
                .lineLimit(1)
                .padding(.top, 20)

            VStack(alignment: .leading, spacing: 8) {
                Text("Rituals:")
                    .font(.sfPro(16, .bold))
                    .foregroundStyle(AppColors.textPrimary)

                ForEach(Array(run.actions.enumerated()), id: \.element.id) { index, action in
                    RitualActionRow(
                        action: action,
                        style: .compact,
                        isHighlighted: index == currentIndex && !isPaused,
                        trailingSymbol: nil,
                        trailingAction: nil
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 4)

            Spacer()

            HStack(spacing: 20) {
                Button {
                    withAnimation(.snappy(duration: 0.25)) {
                        isPaused.toggle()
                    }
                } label: {
                    Image(systemName: isPaused ? "play.fill" : "pause.fill")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundStyle(AppColors.textPrimary)
                        .frame(width: 80, height: 80)
                        .background(
                            Circle()
                                .fill(AppColors.sliderFill)
                        )
                }
                .buttonStyle(.plain)

                Button {
                    advanceStep()
                } label: {
                    Image(systemName: "forward.end.fill")
                        .font(.system(size: 30, weight: .medium))
                        .foregroundStyle(Color.white)
                        .frame(width: 80, height: 80)
                        .background(
                            Circle()
                                .fill(AppColors.tabBarSelected)
                        )
                }
                .buttonStyle(.plain)
            }

            Spacer()
                .frame(height: 32)
        }
    }

    private var completionView: some View {
        VStack {
            Spacer()

            Text("🌅")
                .font(.system(size: 128))

            Text("Ritual Complete!")
                .font(.sfPro(32, .bold))
                .foregroundStyle(AppColors.tabBarSelected)

            Text("You spent \(run.totalMinutes) minutes on yourself")
                .font(.sfPro(16, .regular))
                .foregroundStyle(AppColors.textPrimary)
                .padding(.top, 2)

            Spacer()

            Button {
                router.push(.ritualReflection(run))
            } label: {
                Text("Continue")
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
            .padding(.horizontal, 22)
            .padding(.bottom, 16)
        }
    }

    private func tick() {
        guard !run.actions.isEmpty else {
            isCompleted = true
            return
        }

        if currentRemaining > 1 {
            currentRemaining -= 1
            return
        }

        advanceStep()
    }

    private func advanceStep() {
        guard !run.actions.isEmpty else {
            isCompleted = true
            return
        }

        if currentIndex < run.actions.count - 1 {
            currentIndex += 1
            currentRemaining = max(run.actions[currentIndex].durationMinutes * 60, 0)
            return
        }

        isCompleted = true
    }
}

#Preview {
    NavigationStack {
        RitualTimerView(
            run: RitualRunResult(actions: AppStore.defaultActions.prefix(3).map { $0 }, totalMinutes: 10)
        )
        .environmentObject(AppRouter())
    }
}
