import SwiftUI

struct CustomActionCreatorView: View {
    @EnvironmentObject private var store: AppStore
    @EnvironmentObject private var router: AppRouter

    @State private var name = ""
    @State private var selectedEmoji = "⭐"
    @State private var duration: Double = 5

    private let emojiOptions = ["⭐", "🎯", "🎨", "🎵", "📝", "🔔", "💡", "🌟", "🎪", "🎭"]

    private var canCreate: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                Text("Action Name")
                    .font(.sfPro(16, .semibold))
                    .foregroundStyle(AppColors.textPrimary)

                TextField("e.g., Meditation", text: $name)
                    .font(.sfPro(14, .regular))
                    .padding(.horizontal, 14)
                    .frame(height: 44)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(Color.white.opacity(0.58))
                    )

                Text("Choose Emoji")
                    .font(.sfPro(16, .semibold))
                    .foregroundStyle(AppColors.textPrimary)

                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 5), spacing: 12) {
                    ForEach(emojiOptions, id: \.self) { emoji in
                        Button {
                            selectedEmoji = emoji
                        } label: {
                            Text(emoji)
                                .font(.system(size: 26))
                                .frame(maxWidth: .infinity)
                                .frame(height: 64)
                                .background(
                                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                                        .fill(selectedEmoji == emoji ? AppColors.cardBackground : Color.white.opacity(0.9))
                                )
                                .overlay {
                                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                                        .stroke(Color.white.opacity(0.45), lineWidth: 0.8)
                                }
                        }
                        .buttonStyle(.plain)
                    }
                }

                Text("Duration: \(Int(duration)) min")
                    .font(.sfPro(16, .semibold))
                    .foregroundStyle(AppColors.textPrimary)

                Slider(value: $duration, in: 1...15, step: 1)
                    .tint(AppColors.sliderFill)
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
            .padding(.bottom, 110)
        }
        .background(AppColors.background)
        .navigationTitle("Custom Action")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    router.pop()
                } label: {
                    Image(systemName: "xmark")
                        .foregroundStyle(AppColors.textPrimary)
                }
            }
        }
        .safeAreaInset(edge: .bottom) {
            Button {
                store.addCustomAction(
                    title: name,
                    emoji: selectedEmoji,
                    durationMinutes: Int(duration)
                )
                router.pop()
            } label: {
                Text("Create Custom Action")
                    .font(.sfPro(16, .bold))
                    .foregroundStyle(canCreate ? Color.white : Color.white.opacity(0.88))
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(canCreate ? AppColors.tabBarSelected : AppColors.buttonSecondary)
                    )
            }
            .buttonStyle(.plain)
            .disabled(!canCreate)
            .padding(.horizontal, 16)
            .padding(.bottom, 12)
        }
    }
}

#Preview {
    CustomActionCreatorView()
        .environmentObject(AppStore())
        .environmentObject(AppRouter())
}
