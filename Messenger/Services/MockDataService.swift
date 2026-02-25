import Foundation
import SwiftUI

class MockDataService {
    static let shared = MockDataService()

    let currentUser = User(
        name: "You",
        phone: "+1 (555) 000-0000",
        about: "Available",
        avatarColor: .teal,
        isOnline: true,
        lastSeen: Date()
    )

    lazy var contacts: [User] = [
        User(name: "Alice Johnson", phone: "+1 (555) 101-2020", about: "Living my best life ✨", avatarColor: .purple, isOnline: true, lastSeen: Date()),
        User(name: "Bob Smith", phone: "+1 (555) 202-3030", about: "At work 💼", avatarColor: .blue, isOnline: false, lastSeen: Date().addingTimeInterval(-3600)),
        User(name: "Carol Williams", phone: "+1 (555) 303-4040", about: "On vacation 🏖️", avatarColor: .orange, isOnline: false, lastSeen: Date().addingTimeInterval(-7200)),
        User(name: "David Brown", phone: "+1 (555) 404-5050", about: "Busy", avatarColor: .green, isOnline: true, lastSeen: Date()),
        User(name: "Emma Davis", phone: "+1 (555) 505-6060", about: "Hey there! I am using Messenger.", avatarColor: .pink, isOnline: false, lastSeen: Date().addingTimeInterval(-1800)),
        User(name: "Frank Miller", phone: "+1 (555) 606-7070", about: "Gaming 🎮", avatarColor: .indigo, isOnline: true, lastSeen: Date()),
        User(name: "Grace Wilson", phone: "+1 (555) 707-8080", about: "Reading 📚", avatarColor: .mint, isOnline: false, lastSeen: Date().addingTimeInterval(-10800)),
        User(name: "Henry Taylor", phone: "+1 (555) 808-9090", about: "Coffee lover ☕", avatarColor: .brown, isOnline: false, lastSeen: Date().addingTimeInterval(-86400)),
        User(name: "Ivy Anderson", phone: "+1 (555) 909-1010", about: "Coding 💻", avatarColor: .cyan, isOnline: true, lastSeen: Date()),
        User(name: "Jack Thomas", phone: "+1 (555) 111-1212", about: "Exploring the world 🌍", avatarColor: .red, isOnline: false, lastSeen: Date().addingTimeInterval(-43200))
    ]

    lazy var chats: [Chat] = {
        var chatList: [Chat] = []

        // Chat with Alice
        let aliceMessages: [Message] = [
            Message(content: "Hey! How are you doing? 😊", timestamp: Date().addingTimeInterval(-86400), isFromCurrentUser: false, status: .read),
            Message(content: "I'm great! Just finished that project we talked about", timestamp: Date().addingTimeInterval(-86000), isFromCurrentUser: true, status: .read),
            Message(content: "Oh wow, that's amazing! How did it go?", timestamp: Date().addingTimeInterval(-85000), isFromCurrentUser: false, status: .read),
            Message(content: "Really well! The client loved it 🎉", timestamp: Date().addingTimeInterval(-84000), isFromCurrentUser: true, status: .read),
            Message(content: "That's fantastic! We should celebrate!", timestamp: Date().addingTimeInterval(-3600), isFromCurrentUser: false, status: .read),
            Message(content: "Absolutely! How about dinner tonight?", timestamp: Date().addingTimeInterval(-3500), isFromCurrentUser: true, status: .delivered),
            Message(content: "Sounds perfect! Let's go to that new Italian place 🍝", timestamp: Date().addingTimeInterval(-300), isFromCurrentUser: false, status: .read),
        ]
        chatList.append(Chat(contact: contacts[0], messages: aliceMessages, unreadCount: 1, isPinned: true))

        // Chat with Bob
        let bobMessages: [Message] = [
            Message(content: "Can you send me the report?", timestamp: Date().addingTimeInterval(-7200), isFromCurrentUser: false, status: .read),
            Message(content: "Sure, I'll email it in 5 minutes", timestamp: Date().addingTimeInterval(-7100), isFromCurrentUser: true, status: .read),
            Message(content: "Thanks! Also, are we still on for the meeting tomorrow?", timestamp: Date().addingTimeInterval(-7000), isFromCurrentUser: false, status: .read),
            Message(content: "Yes, 10 AM in the conference room", timestamp: Date().addingTimeInterval(-6900), isFromCurrentUser: true, status: .delivered),
            Message(content: "Perfect, see you there 👍", timestamp: Date().addingTimeInterval(-1800), isFromCurrentUser: false, status: .read),
        ]
        chatList.append(Chat(contact: contacts[1], messages: bobMessages, unreadCount: 0, isPinned: true))

        // Chat with Carol
        let carolMessages: [Message] = [
            Message(content: "Look at this sunset! 🌅", timestamp: Date().addingTimeInterval(-43200), isFromCurrentUser: false, status: .read),
            Message(content: "Wow, where are you??", timestamp: Date().addingTimeInterval(-43100), isFromCurrentUser: true, status: .read),
            Message(content: "Bali! It's absolutely gorgeous here", timestamp: Date().addingTimeInterval(-43000), isFromCurrentUser: false, status: .read),
            Message(content: "So jealous! Enjoy your vacation!", timestamp: Date().addingTimeInterval(-42900), isFromCurrentUser: true, status: .read),
            Message(content: "Haha thanks! I'll bring you back something 🎁", timestamp: Date().addingTimeInterval(-14400), isFromCurrentUser: false, status: .read),
        ]
        chatList.append(Chat(contact: contacts[2], messages: carolMessages, unreadCount: 2))

        // Chat with David
        let davidMessages: [Message] = [
            Message(content: "Did you watch the game last night? ⚽", timestamp: Date().addingTimeInterval(-28800), isFromCurrentUser: false, status: .read),
            Message(content: "Yes! What an incredible match!", timestamp: Date().addingTimeInterval(-28700), isFromCurrentUser: true, status: .read),
            Message(content: "That last-minute goal was insane!", timestamp: Date().addingTimeInterval(-28600), isFromCurrentUser: false, status: .read),
            Message(content: "I know right! My neighbors probably heard me screaming 😂", timestamp: Date().addingTimeInterval(-28500), isFromCurrentUser: true, status: .read),
            Message(content: "Haha same here! Next game is on Saturday, wanna watch together?", timestamp: Date().addingTimeInterval(-600), isFromCurrentUser: false, status: .read),
        ]
        chatList.append(Chat(contact: contacts[3], messages: davidMessages, unreadCount: 1))

        // Chat with Emma
        let emmaMessages: [Message] = [
            Message(content: "Happy birthday! 🎂🎉", timestamp: Date().addingTimeInterval(-172800), isFromCurrentUser: true, status: .read),
            Message(content: "Thank you so much! 🥰", timestamp: Date().addingTimeInterval(-172700), isFromCurrentUser: false, status: .read),
            Message(content: "How was the party?", timestamp: Date().addingTimeInterval(-86400), isFromCurrentUser: true, status: .read),
            Message(content: "It was amazing! Wish you could have been there", timestamp: Date().addingTimeInterval(-86300), isFromCurrentUser: false, status: .read),
        ]
        chatList.append(Chat(contact: contacts[4], messages: emmaMessages, unreadCount: 0))

        // Chat with Frank
        let frankMessages: [Message] = [
            Message(content: "Wanna play some games tonight? 🎮", timestamp: Date().addingTimeInterval(-5400), isFromCurrentUser: false, status: .read),
            Message(content: "Sure! What are we playing?", timestamp: Date().addingTimeInterval(-5300), isFromCurrentUser: true, status: .read),
            Message(content: "I was thinking we could try that new co-op game", timestamp: Date().addingTimeInterval(-5200), isFromCurrentUser: false, status: .read),
            Message(content: "I'm in! Let me download it first", timestamp: Date().addingTimeInterval(-5100), isFromCurrentUser: true, status: .delivered),
            Message(content: "Cool, I'll set up the lobby. Join when you're ready!", timestamp: Date().addingTimeInterval(-900), isFromCurrentUser: false, status: .read),
        ]
        chatList.append(Chat(contact: contacts[5], messages: frankMessages, unreadCount: 3))

        // Chat with Grace
        let graceMessages: [Message] = [
            Message(content: "Have you read 'The Great Gatsby'?", timestamp: Date().addingTimeInterval(-259200), isFromCurrentUser: false, status: .read),
            Message(content: "Yes! One of my favorites", timestamp: Date().addingTimeInterval(-259100), isFromCurrentUser: true, status: .read),
            Message(content: "I just finished it. So beautifully written!", timestamp: Date().addingTimeInterval(-259000), isFromCurrentUser: false, status: .read),
        ]
        chatList.append(Chat(contact: contacts[6], messages: graceMessages, unreadCount: 0, isMuted: true))

        // Chat with Henry
        let henryMessages: [Message] = [
            Message(content: "Found this amazing coffee shop downtown ☕", timestamp: Date().addingTimeInterval(-172800), isFromCurrentUser: false, status: .read),
            Message(content: "Oh nice! What's it called?", timestamp: Date().addingTimeInterval(-172700), isFromCurrentUser: true, status: .read),
            Message(content: "Bean & Brew. You have to try their cold brew!", timestamp: Date().addingTimeInterval(-172600), isFromCurrentUser: false, status: .read),
            Message(content: "Added to my list! Thanks for the rec 🙏", timestamp: Date().addingTimeInterval(-172500), isFromCurrentUser: true, status: .read),
        ]
        chatList.append(Chat(contact: contacts[7], messages: henryMessages, unreadCount: 0))

        return chatList
    }()

    lazy var statuses: [Status] = [
        Status(user: contacts[0], timestamp: Date().addingTimeInterval(-3600), content: "Beautiful day outside! ☀️", backgroundColor: .purple),
        Status(user: contacts[2], timestamp: Date().addingTimeInterval(-7200), content: "Exploring new places 🗺️", backgroundColor: .orange),
        Status(user: contacts[3], timestamp: Date().addingTimeInterval(-1800), content: "Match day! ⚽🔥", backgroundColor: .green),
        Status(user: contacts[5], timestamp: Date().addingTimeInterval(-5400), content: "New game is 🔥🔥🔥", backgroundColor: .indigo),
        Status(user: contacts[8], timestamp: Date().addingTimeInterval(-900), content: "Just shipped a new feature! 🚀", backgroundColor: .cyan),
    ]

    lazy var callHistory: [CallRecord] = [
        CallRecord(contact: contacts[0], timestamp: Date().addingTimeInterval(-3600), callType: .video, direction: .incoming, duration: 1245),
        CallRecord(contact: contacts[1], timestamp: Date().addingTimeInterval(-7200), callType: .audio, direction: .outgoing, duration: 340),
        CallRecord(contact: contacts[3], timestamp: Date().addingTimeInterval(-14400), callType: .audio, direction: .missed),
        CallRecord(contact: contacts[5], timestamp: Date().addingTimeInterval(-28800), callType: .video, direction: .outgoing, duration: 3600),
        CallRecord(contact: contacts[2], timestamp: Date().addingTimeInterval(-43200), callType: .audio, direction: .incoming, duration: 120),
        CallRecord(contact: contacts[4], timestamp: Date().addingTimeInterval(-86400), callType: .video, direction: .missed),
        CallRecord(contact: contacts[0], timestamp: Date().addingTimeInterval(-90000), callType: .audio, direction: .outgoing, duration: 890),
        CallRecord(contact: contacts[8], timestamp: Date().addingTimeInterval(-100800), callType: .video, direction: .incoming, duration: 2400),
        CallRecord(contact: contacts[7], timestamp: Date().addingTimeInterval(-172800), callType: .audio, direction: .outgoing, duration: 60),
    ]
}
