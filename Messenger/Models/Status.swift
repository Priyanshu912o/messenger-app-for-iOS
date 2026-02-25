import Foundation
import SwiftUI

struct Status: Identifiable {
    let id: UUID
    var user: User
    var timestamp: Date
    var content: String
    var backgroundColor: Color
    var isSeen: Bool

    init(
        id: UUID = UUID(),
        user: User,
        timestamp: Date = Date(),
        content: String,
        backgroundColor: Color = .green,
        isSeen: Bool = false
    ) {
        self.id = id
        self.user = user
        self.timestamp = timestamp
        self.content = content
        self.backgroundColor = backgroundColor
        self.isSeen = isSeen
    }

    var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: timestamp, relativeTo: Date())
    }
}

enum CallType: String {
    case audio = "phone.fill"
    case video = "video.fill"
}

enum CallDirection {
    case incoming
    case outgoing
    case missed

    var icon: String {
        switch self {
        case .incoming: return "phone.arrow.down.left.fill"
        case .outgoing: return "phone.arrow.up.right.fill"
        case .missed: return "phone.down.fill"
        }
    }

    var color: SwiftUI.Color {
        switch self {
        case .incoming: return .green
        case .outgoing: return .blue
        case .missed: return .red
        }
    }
}

struct CallRecord: Identifiable {
    let id: UUID
    var contact: User
    var timestamp: Date
    var callType: CallType
    var direction: CallDirection
    var duration: TimeInterval?

    init(
        id: UUID = UUID(),
        contact: User,
        timestamp: Date = Date(),
        callType: CallType = .audio,
        direction: CallDirection = .outgoing,
        duration: TimeInterval? = nil
    ) {
        self.id = id
        self.contact = contact
        self.timestamp = timestamp
        self.callType = callType
        self.direction = direction
        self.duration = duration
    }

    var durationText: String {
        guard let duration = duration else { return "No answer" }
        let mins = Int(duration) / 60
        let secs = Int(duration) % 60
        if mins > 0 {
            return "\(mins)m \(secs)s"
        }
        return "\(secs)s"
    }
}
