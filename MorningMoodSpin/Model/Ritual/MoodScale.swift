import SwiftUI

struct MoodScale {
    static func emoji(for score: Int) -> String {
        switch score {
        case 1:
            return "😫"
        case 2:
            return "😕"
        case 3:
            return "🙁"
        case 4:
            return "😐"
        case 5:
            return "🙂"
        case 6:
            return "😊"
        case 7:
            return "😄"
        case 8:
            return "😁"
        case 9:
            return "😃"
        default:
            return "🤩"
        }
    }

    static func chartColor(for score: Int) -> Color {
        switch score {
        case 1:
            return Color(hex: "FF4A55")
        case 2:
            return Color(hex: "FF8A4A")
        case 3:
            return Color(hex: "FFB84A")
        case 4:
            return Color(hex: "F4DF4A")
        case 5:
            return Color(hex: "B4F14A")
        case 6:
            return Color(hex: "4AFF5F")
        case 7:
            return Color(hex: "4AEFCD")
        case 8:
            return Color(hex: "4ABAFF")
        case 9:
            return Color(hex: "4A4AFF")
        default:
            return Color(hex: "B84AFF")
        }
    }
}
