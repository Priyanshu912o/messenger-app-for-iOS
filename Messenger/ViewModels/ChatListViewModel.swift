import Foundation
import SwiftUI

class ChatListViewModel: ObservableObject {
    @Published var chats: [Chat] = []
    @Published var searchText: String = ""
    @Published var showingNewChat: Bool = false

    private let dataService = MockDataService.shared

    init() {
        loadChats()
    }

    func loadChats() {
        chats = dataService.chats
    }

    var pinnedChats: [Chat] {
        filteredChats.filter { $0.isPinned }
    }

    var unpinnedChats: [Chat] {
        filteredChats.filter { !$0.isPinned }
    }

    var filteredChats: [Chat] {
        if searchText.isEmpty {
            return chats.filter { !$0.isArchived }
                .sorted { $0.lastMessageTime > $1.lastMessageTime }
        }
        return chats.filter { !$0.isArchived && $0.contact.name.localizedCaseInsensitiveContains(searchText) }
            .sorted { $0.lastMessageTime > $1.lastMessageTime }
    }

    var totalUnreadCount: Int {
        chats.reduce(0) { $0 + $1.unreadCount }
    }

    func togglePin(for chat: Chat) {
        if let index = chats.firstIndex(where: { $0.id == chat.id }) {
            chats[index].isPinned.toggle()
        }
    }

    func toggleMute(for chat: Chat) {
        if let index = chats.firstIndex(where: { $0.id == chat.id }) {
            chats[index].isMuted.toggle()
        }
    }

    func archiveChat(_ chat: Chat) {
        if let index = chats.firstIndex(where: { $0.id == chat.id }) {
            chats[index].isArchived = true
        }
    }

    func deleteChat(_ chat: Chat) {
        chats.removeAll { $0.id == chat.id }
    }

    func markAsRead(_ chat: Chat) {
        if let index = chats.firstIndex(where: { $0.id == chat.id }) {
            chats[index].unreadCount = 0
        }
    }

    func createChat(with contact: User) -> Chat {
        if let existing = chats.first(where: { $0.contact.id == contact.id }) {
            return existing
        }
        let newChat = Chat(contact: contact)
        chats.insert(newChat, at: 0)
        return newChat
    }
}
