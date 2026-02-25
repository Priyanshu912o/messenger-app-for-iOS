import Foundation
import SwiftUI

// MARK: - Date Extensions
extension Date {
    func chatTimeString() -> String {
        let calendar = Calendar.current
        let now = Date()

        if calendar.isDateInToday(self) {
            let formatter = DateFormatter()
            formatter.dateFormat = "h:mm a"
            return formatter.string(from: self)
        } else if calendar.isDateInYesterday(self) {
            return "Yesterday"
        } else if let daysAgo = calendar.dateComponents([.day], from: self, to: now).day, daysAgo < 7 {
            let formatter = DateFormatter()
            formatter.dateFormat = "EEEE"
            return formatter.string(from: self)
        } else {
            let formatter = DateFormatter()
            formatter.dateFormat = "MM/dd/yy"
            return formatter.string(from: self)
        }
    }

    func messageTimeString() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        return formatter.string(from: self)
    }

    func lastSeenString() -> String {
        let calendar = Calendar.current
        let now = Date()

        if calendar.isDateInToday(self) {
            let formatter = DateFormatter()
            formatter.dateFormat = "h:mm a"
            return "last seen today at \(formatter.string(from: self))"
        } else if calendar.isDateInYesterday(self) {
            let formatter = DateFormatter()
            formatter.dateFormat = "h:mm a"
            return "last seen yesterday at \(formatter.string(from: self))"
        } else {
            let formatter = DateFormatter()
            formatter.dateFormat = "MM/dd/yy"
            return "last seen \(formatter.string(from: self))"
        }
    }
}

// MARK: - Color Theme
struct AppTheme {
    // Primary brand colors
    static let primary = Color(red: 0.0, green: 0.51, blue: 0.47)          // Teal
    static let primaryDark = Color(red: 0.0, green: 0.41, blue: 0.37)
    static let primaryLight = Color(red: 0.22, green: 0.74, blue: 0.69)

    // Message bubbles
    static let sentBubble = Color(red: 0.86, green: 0.96, blue: 0.83)      // Light green
    static let receivedBubble = Color(.systemBackground)
    static let sentBubbleDark = Color(red: 0.0, green: 0.37, blue: 0.33)
    static let receivedBubbleDark = Color(red: 0.15, green: 0.20, blue: 0.25)

    // Accent
    static let accent = Color(red: 0.15, green: 0.68, blue: 0.38)          // Green check
    static let unreadBadge = Color(red: 0.15, green: 0.68, blue: 0.38)

    // Background
    static let chatBackground = Color(red: 0.93, green: 0.90, blue: 0.85)
    static let chatBackgroundDark = Color(red: 0.07, green: 0.11, blue: 0.15)

    // Tab bar
    static let tabBarActive = primary
    static let tabBarInactive = Color.gray

    // Wallpaper pattern colors
    static let wallpaperLight = Color(red: 0.88, green: 0.86, blue: 0.82)
    static let wallpaperDark = Color(red: 0.05, green: 0.09, blue: 0.12)
}

// MARK: - View Extensions
extension View {
    func avatarStyle(size: CGFloat, color: Color) -> some View {
        self
            .font(.system(size: size * 0.4, weight: .semibold))
            .foregroundColor(.white)
            .frame(width: size, height: size)
            .background(
                LinearGradient(
                    colors: [color, color.opacity(0.7)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(Circle())
    }
}
