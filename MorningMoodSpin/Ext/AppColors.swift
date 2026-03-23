import SwiftUI

extension Color {
    init(hex: String, opacity: Double = 1.0) {
        let cleaned = hex
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "#", with: "")
            .uppercased()

        var value: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&value)

        let a: UInt64
        let r: UInt64
        let g: UInt64
        let b: UInt64

        switch cleaned.count {
        case 3:
            a = 255
            r = ((value >> 8) & 0xF) * 17
            g = ((value >> 4) & 0xF) * 17
            b = (value & 0xF) * 17
        case 6:
            a = 255
            r = (value >> 16) & 0xFF
            g = (value >> 8) & 0xFF
            b = value & 0xFF
        case 8:
            a = (value >> 24) & 0xFF
            r = (value >> 16) & 0xFF
            g = (value >> 8) & 0xFF
            b = value & 0xFF
        default:
            a = 255
            r = 0
            g = 0
            b = 0
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: min(max(Double(a) / 255 * opacity, 0), 1)
        )
    }

    init(hex: UInt, opacity: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: min(max(opacity, 0), 1)
        )
    }
}

enum AppColors {
    static let background = Color(hex: "F1F1F1")
    static let textPrimary = Color.black
    static let textSecondary = Color(hex: "545454")

    static let buttonPrimary = Color(hex: "FDC720")
    static let buttonSecondary = Color(hex: "545454")
    static let tabBarSelected = Color(hex: "1C398E")
    static let cardBackground = Color(hex: "FEF9C2")
    static let sliderFill = Color(hex: "FDC700")
    static let toggleGray = Color(hex: "3C3C43", opacity: 0.36)
    static let segmentedBackground = Color(hex: "767680", opacity: 0.12)
    static let segmentedDivider = Color(hex: "3C3043", opacity: 0.36)

    static let brandGradientStart = Color(hex: "1C398E")
    static let brandGradientEnd = Color(hex: "1447E6")
    static let brandGradientColors = [brandGradientStart, brandGradientEnd]
    static let brandGradient = LinearGradient(
        colors: brandGradientColors,
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let chartOrange = Color(hex: "FF8A4A")
    static let chartPurple = Color(hex: "C34AFF")
    static let chartBlue = Color(hex: "5347AF")
    static let chartGreen = Color(hex: "4AFF5F")
    static let chartCyan = Color(hex: "4ABAFF")
}
