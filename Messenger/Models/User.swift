import Foundation
import SwiftUI

struct User: Identifiable, Hashable {
    let id: UUID
    var name: String
    var phone: String
    var about: String
    var avatarColor: Color
    var isOnline: Bool
    var lastSeen: Date

    init(
        id: UUID = UUID(),
        name: String,
        phone: String = "",
        about: String = "Hey there! I am using Messenger.",
        avatarColor: Color = .blue,
        isOnline: Bool = false,
        lastSeen: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.phone = phone
        self.about = about
        self.avatarColor = avatarColor
        self.isOnline = isOnline
        self.lastSeen = lastSeen
    }

    var initials: String {
        let parts = name.split(separator: " ")
        if parts.count >= 2 {
            return String(parts[0].prefix(1) + parts[1].prefix(1)).uppercased()
        }
        return String(name.prefix(2)).uppercased()
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    static func == (lhs: User, rhs: User) -> Bool {
        lhs.id == rhs.id
    }
}
