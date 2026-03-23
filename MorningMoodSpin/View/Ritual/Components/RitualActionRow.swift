import SwiftUI

enum RitualActionRowStyle {
    case builder
    case compact
    case library

    var titleFont: Font {
        switch self {
        case .builder:
            return .sfPro(16, .medium)
        case .compact:
            return .sfPro(12, .regular)
        case .library:
            return .sfPro(13, .semibold)
        }
    }

    var subtitleFont: Font {
        switch self {
        case .builder, .compact:
            return .sfPro(12, .regular)
        case .library:
            return .sfPro(10, .regular)
        }
    }

    var durationFont: Font {
        switch self {
        case .builder, .compact:
            return .sfPro(12, .regular)
        case .library:
            return .sfPro(11, .regular)
        }
    }
}

struct RitualActionRow: View {
    let action: RitualAction
    var style: RitualActionRowStyle = .library
    var showsDuration: Bool = true
    var isHighlighted: Bool = false
    var showsDragHandle: Bool = false
    var trailingSymbol: String?
    var trailingAction: (() -> Void)?

    var body: some View {
        HStack(spacing: 10) {
            if showsDragHandle {
                DragHandleView()
            }

            Text(action.emoji)
                .font(.system(size: 14))

            VStack(alignment: .leading, spacing: 1) {
                Text(action.title)
                    .font(style.titleFont)
                    .foregroundStyle(AppColors.textPrimary)

                Text(action.subtitle)
                    .font(style.subtitleFont)
                    .foregroundStyle(AppColors.textSecondary.opacity(0.78))
                    .lineLimit(1)
            }

            Spacer(minLength: 6)

            if showsDuration {
                Text("\(action.durationMinutes) min")
                    .font(style.durationFont)
                    .foregroundStyle(AppColors.textSecondary)
            }

            if let trailingSymbol {
                Button {
                    trailingAction?()
                } label: {
                    Image(systemName: trailingSymbol)
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(AppColors.textSecondary)
                        .frame(width: 18, height: 18)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(Color.white.opacity(0.58))
        )
        .overlay {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .stroke(isHighlighted ? AppColors.sliderFill : Color.clear, lineWidth: 1.2)
        }
    }
}
