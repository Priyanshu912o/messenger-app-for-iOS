import SwiftUI

struct ChatRowView: View {
    let chat: Chat

    var body: some View {
        HStack(spacing: 14) {
            // Avatar
            ZStack(alignment: .bottomTrailing) {
                Text(chat.contact.initials)
                    .avatarStyle(size: 56, color: chat.contact.avatarColor)

                if chat.contact.isOnline {
                    Circle()
                        .fill(Color.green)
                        .frame(width: 14, height: 14)
                        .overlay(
                            Circle()
                                .stroke(Color(.systemBackground), lineWidth: 2)
                        )
                        .offset(x: 2, y: 2)
                }
            }

            // Chat info
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(chat.contact.name)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.primary)
                        .lineLimit(1)

                    Spacer()

                    Text(chat.lastMessageTime.chatTimeString())
                        .font(.system(size: 13))
                        .foregroundColor(chat.unreadCount > 0 ? AppTheme.unreadBadge : .secondary)
                }

                HStack(spacing: 4) {
                    // Delivery status for sent messages
                    if let lastMsg = chat.lastMessage, lastMsg.isFromCurrentUser {
                        Image(systemName: lastMsg.status.icon)
                            .font(.system(size: 12))
                            .foregroundColor(lastMsg.status == .read ? AppTheme.accent : .secondary)
                    }

                    Text(chat.lastMessageText)
                        .font(.system(size: 15))
                        .foregroundColor(.secondary)
                        .lineLimit(2)

                    Spacer()

                    HStack(spacing: 6) {
                        if chat.isMuted {
                            Image(systemName: "speaker.slash.fill")
                                .font(.system(size: 12))
                                .foregroundColor(.secondary)
                        }

                        if chat.isPinned {
                            Image(systemName: "pin.fill")
                                .font(.system(size: 12))
                                .foregroundColor(.secondary)
                                .rotationEffect(.degrees(45))
                        }

                        if chat.unreadCount > 0 {
                            Text("\(chat.unreadCount)")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.white)
                                .frame(minWidth: 22, minHeight: 22)
                                .background(AppTheme.unreadBadge)
                                .clipShape(Capsule())
                        }
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    let user = User(name: "Alice Johnson", avatarColor: .purple, isOnline: true)
    let messages = [
        Message(content: "Hey, how are you?", isFromCurrentUser: false, status: .read)
    ]
    let chat = Chat(contact: user, messages: messages, unreadCount: 3, isPinned: true)

    return List {
        ChatRowView(chat: chat)
    }
    .listStyle(.plain)
}
