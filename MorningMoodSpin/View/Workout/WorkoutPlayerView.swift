import SwiftUI
import Combine

struct WorkoutPlayerView: View {
    let level: WorkoutLevel

    @EnvironmentObject private var router: AppRouter
    @State private var currentIndex = 0
    @State private var secondsRemaining = 30
    @State private var isPaused = false
    @State private var isCompleted = false

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private var currentExercise: WorkoutExercise {
        level.exercises[currentIndex]
    }

    private var timerText: String {
        String(format: "00:%02d", secondsRemaining)
    }

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            if isCompleted {
                completedView
            } else {
                activeExerciseView
            }
        }
        .onReceive(timer) { _ in
            guard !isPaused, !isCompleted else { return }
            tick()
        }
        .navigationBarBackButtonHidden(true)
    }

    private var activeExerciseView: some View {
        VStack {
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

                    Text("\(currentIndex + 1)/\(level.exercises.count)")
                        .font(.sfPro(16, .semibold))
                        .foregroundStyle(AppColors.tabBarSelected)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 6)

            Spacer(minLength: 24)

            Text(currentExercise.emoji)
                .font(.system(size: 128))

            Text(currentExercise.title)
                .font(.sfPro(24, .medium))
                .foregroundStyle(AppColors.textPrimary)

            Text(currentExercise.description)
                .font(.sfPro(16, .regular))
                .foregroundStyle(AppColors.textPrimary.opacity(0.8))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 28)

            Text(timerText)
                .font(.sfPro(96, .heavy))
                .monospacedDigit()
                .foregroundStyle(AppColors.brandGradient)
                .padding(.top, 18)

            Spacer(minLength: 20)

            HStack(spacing: 18) {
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
                    goToNextExercise()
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

            Button {
                router.pop()
            } label: {
                Text("Finish early")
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
            .padding(.bottom, 18)
            .padding(.top, 22)
        }
    }

    private var completedView: some View {
        VStack {
            Spacer()

            Text("⚡")
                .font(.system(size: 128))

            Text("You woke up your\nbody!")
                .font(.sfPro(32, .bold))
                .multilineTextAlignment(.center)
                .foregroundStyle(AppColors.tabBarSelected)

            Text("Great job on completing the workout")
                .font(.sfPro(16, .regular))
                .foregroundStyle(AppColors.textPrimary)
                .padding(.top, 4)

            Spacer()

            Button {
                router.pop()
            } label: {
                Text("Done")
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
            .padding(.bottom, 18)
        }
    }

    private func tick() {
        if secondsRemaining > 1 {
            secondsRemaining -= 1
            return
        }

        goToNextExercise()
    }

    private func goToNextExercise() {
        if currentIndex < level.exercises.count - 1 {
            currentIndex += 1
            secondsRemaining = 30
            return
        }

        isCompleted = true
    }
}
