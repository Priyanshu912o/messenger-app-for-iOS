import Foundation
import SwiftUI

class ChatViewModel: ObservableObject {
    @Published var messages: [Message] = []
    @Published var messageText: String = ""
    @Published var chat: Chat

    init(chat: Chat) {
        self.chat = chat
        self.messages = chat.messages
    }

    func sendMessage() {
        let trimmed = messageText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        let newMessage = Message(
            content: trimmed,
            timestamp: Date(),
            isFromCurrentUser: true,
            type: .text,
            status: .sent
        )
        messages.append(newMessage)
        chat.messages.append(newMessage)
        messageText = ""

        // Simulate delivery after a short delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            guard let self = self else { return }
            if let index = self.messages.firstIndex(where: { $0.id == newMessage.id }) {
                self.messages[index].status = .delivered
            }
        }

        // Simulate auto-reply
        simulateReply()
    }

    private func simulateReply() {
        let replies = [
            "That's interesting! Tell me more 😊",
            "Haha, that's funny! 😂",
            "Sure, sounds good! 👍",
            "I'll get back to you on that",
            "Oh wow, really? 😮",
            "Thanks for letting me know!",
            "Great idea! Let's do it 🎉",
            "I was just thinking the same thing!",
            "No worries at all 😊",
            "Perfect! See you then 👋",
        ]

        let delay = Double.random(in: 2.0...4.0)
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
            guard let self = self else { return }
            let reply = Message(
                content: replies.randomElement() ?? "👍",
                timestamp: Date(),
                isFromCurrentUser: false,
                type: .text,
                status: .read
            )
            self.messages.append(reply)
            self.chat.messages.append(reply)
        }
    }

    var groupedMessages: [(String, [Message])] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: messages) { message -> String in
            if calendar.isDateInToday(message.timestamp) {
                return "Today"
            } else if calendar.isDateInYesterday(message.timestamp) {
                return "Yesterday"
            } else {
                let formatter = DateFormatter()
                formatter.dateFormat = "MMMM d, yyyy"
                return formatter.string(from: message.timestamp)
            }
        }
        return grouped.sorted { pair1, pair2 in
            let date1 = pair1.1.first?.timestamp ?? Date()
            let date2 = pair2.1.first?.timestamp ?? Date()
            return date1 < date2
        }
    }
}
