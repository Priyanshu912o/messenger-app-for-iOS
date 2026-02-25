import Foundation

enum MessageType: String, Codable {
    case text
    case image
    case audio
    case video
    case document
}

enum MessageStatus: String, Codable {
    case sending
    case sent
    case delivered
    case read

    var icon: String {
        switch self {
        case .sending: return "clock"
        case .sent: return "checkmark"
        case .delivered: return "checkmark.circle"
        case .read: return "checkmark.circle.fill"
        }
    }
}

struct Message: Identifiable, Equatable {
    let id: UUID
    var content: String
    var timestamp: Date
    var isFromCurrentUser: Bool
    var type: MessageType
    var status: MessageStatus

    init(
        id: UUID = UUID(),
        content: String,
        timestamp: Date = Date(),
        isFromCurrentUser: Bool,
        type: MessageType = .text,
        status: MessageStatus = .sent
    ) {
        self.id = id
        self.content = content
        self.timestamp = timestamp
        self.isFromCurrentUser = isFromCurrentUser
        self.type = type
        self.status = status
    }

    static func == (lhs: Message, rhs: Message) -> Bool {
        lhs.id == rhs.id
    }
}
