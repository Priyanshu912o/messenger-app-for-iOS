import Foundation

struct Chat: Identifiable, Equatable {
    let id: UUID
    var contact: User
    var messages: [Message]
    var unreadCount: Int
    var isPinned: Bool
    var isMuted: Bool
    var isArchived: Bool

    init(
        id: UUID = UUID(),
        contact: User,
        messages: [Message] = [],
        unreadCount: Int = 0,
        isPinned: Bool = false,
        isMuted: Bool = false,
        isArchived: Bool = false
    ) {
        self.id = id
        self.contact = contact
        self.messages = messages
        self.unreadCount = unreadCount
        self.isPinned = isPinned
        self.isMuted = isMuted
        self.isArchived = isArchived
    }

    var lastMessage: Message? {
        messages.last
    }

    var lastMessageText: String {
        lastMessage?.content ?? "No messages yet"
    }

    var lastMessageTime: Date {
        lastMessage?.timestamp ?? Date()
    }

    static func == (lhs: Chat, rhs: Chat) -> Bool {
        lhs.id == rhs.id
    }
}
