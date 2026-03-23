import SwiftUI

extension Font {
    enum SFProStyle {
        case ultraLight
        case thin
        case light
        case regular
        case medium
        case semibold
        case bold
        case heavy
        case black

        fileprivate var weight: Font.Weight {
            switch self {
            case .ultraLight:
                return .ultraLight
            case .thin:
                return .thin
            case .light:
                return .light
            case .regular:
                return .regular
            case .medium:
                return .medium
            case .semibold:
                return .semibold
            case .bold:
                return .bold
            case .heavy:
                return .heavy
            case .black:
                return .black
            }
        }
    }

    static func sfPro(_ size: CGFloat, _ style: SFProStyle = .regular) -> Font {
        .system(size: size, weight: style.weight, design: .default)
    }
}
