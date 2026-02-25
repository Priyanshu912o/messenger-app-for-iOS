import SwiftUI

struct ChatView: View {
    @StateObject private var viewModel: ChatViewModel
    @FocusState private var isInputFocused: Bool
    @Environment(\.colorScheme) var colorScheme
    @ObservedObject var chatListVM: ChatListViewModel

    init(chat: Chat, chatListVM: ChatListViewModel) {
        _viewModel = StateObject(wrappedValue: ChatViewModel(chat: chat))
        self.chatListVM = chatListVM
    }

    var body: some View {
        VStack(spacing: 0) {
            // Messages
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 2) {
                        ForEach(viewModel.groupedMessages, id: \.0) { dateLabel, messages in
                            // Date header
                            Text(dateLabel)
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.secondary)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 6)
                                .background(
                                    Capsule()
                                        .fill(Color(.systemBackground).opacity(0.9))
                                        .shadow(color: .black.opacity(0.05), radius: 2)
                                )
                                .padding(.vertical, 8)

                            ForEach(messages) { message in
                                MessageBubbleView(message: message)
                                    .id(message.id)
                            }
                        }
                    }
                    .padding(.horizontal, 8)
                    .padding(.top, 8)
                    .padding(.bottom, 8)
                }
                .background(
                    chatWallpaper
                )
                .onChange(of: viewModel.messages.count) { _ in
                    if let lastMessage = viewModel.messages.last {
                        withAnimation(.easeOut(duration: 0.3)) {
                            proxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
                .onAppear {
                    if let lastMessage = viewModel.messages.last {
                        proxy.scrollTo(lastMessage.id, anchor: .bottom)
                    }
                    chatListVM.markAsRead(viewModel.chat)
                }
            }

            // Input bar
            inputBar
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                HStack(spacing: 10) {
                    Text(viewModel.chat.contact.initials)
                        .avatarStyle(size: 34, color: viewModel.chat.contact.avatarColor)

                    VStack(alignment: .leading, spacing: 1) {
                        Text(viewModel.chat.contact.name)
                            .font(.system(size: 16, weight: .semibold))

                        if viewModel.chat.contact.isOnline {
                            Text("online")
                                .font(.system(size: 12))
                                .foregroundColor(AppTheme.primary)
                        } else {
                            Text(viewModel.chat.contact.lastSeen.lastSeenString())
                                .font(.system(size: 12))
                                .foregroundColor(.secondary)
                        }
                    }

                    Spacer()
                }
            }

            ToolbarItemGroup(placement: .navigationBarTrailing) {
                Button {} label: {
                    Image(systemName: "video.fill")
                        .foregroundColor(AppTheme.primary)
                }
                Button {} label: {
                    Image(systemName: "phone.fill")
                        .foregroundColor(AppTheme.primary)
                }
            }
        }
    }

    // MARK: - Chat Wallpaper
    private var chatWallpaper: some View {
        ZStack {
            (colorScheme == .dark ? AppTheme.chatBackgroundDark : AppTheme.chatBackground)
                .ignoresSafeArea()

            // Subtle pattern
            GeometryReader { geo in
                let iconSize: CGFloat = 20
                let spacing: CGFloat = 50
                let columns = Int(geo.size.width / spacing) + 1
                let rows = Int(geo.size.height / spacing) + 1

                ForEach(0..<rows, id: \.self) { row in
                    ForEach(0..<columns, id: \.self) { col in
                        let icons = ["message", "phone", "camera", "heart", "star", "face.smiling", "hand.thumbsup", "music.note"]
                        let icon = icons[(row * columns + col) % icons.count]

                        Image(systemName: icon)
                            .font(.system(size: iconSize))
                            .foregroundColor(colorScheme == .dark
                                ? Color.white.opacity(0.03)
                                : Color.black.opacity(0.03))
                            .position(
                                x: CGFloat(col) * spacing + spacing / 2,
                                y: CGFloat(row) * spacing + spacing / 2
                            )
                    }
                }
            }
        }
    }

    // MARK: - Input Bar
    private var inputBar: some View {
        HStack(spacing: 12) {
            // Attachment button
            Button {} label: {
                Image(systemName: "plus")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.secondary)
            }

            // Text field
            HStack(spacing: 8) {
                TextField("Message", text: $viewModel.messageText, axis: .vertical)
                    .lineLimit(1...5)
                    .focused($isInputFocused)
                    .font(.system(size: 16))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)

                Button {} label: {
                    Image(systemName: "camera.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.secondary)
                }
                .padding(.trailing, 8)
            }
            .background(
                RoundedRectangle(cornerRadius: 22)
                    .fill(Color(.systemGray6))
            )

            // Send / Mic button
            Button {
                if !viewModel.messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    viewModel.sendMessage()
                }
            } label: {
                Image(systemName: viewModel.messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "mic.fill" : "arrow.up.circle.fill")
                    .font(.system(size: 30))
                    .foregroundColor(viewModel.messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? .secondary : AppTheme.primary)
                    .animation(.easeInOut(duration: 0.2), value: viewModel.messageText.isEmpty)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(
            Color(.systemBackground)
                .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: -2)
        )
    }
}

#Preview {
    let user = User(name: "Alice Johnson", avatarColor: .purple, isOnline: true)
    let messages = [
        Message(content: "Hey!", timestamp: Date().addingTimeInterval(-3600), isFromCurrentUser: false, status: .read),
        Message(content: "Hi! How are you?", timestamp: Date().addingTimeInterval(-3500), isFromCurrentUser: true, status: .read),
    ]
    let chat = Chat(contact: user, messages: messages)

    return NavigationStack {
        ChatView(chat: chat, chatListVM: ChatListViewModel())
    }
}
