import SwiftUI

struct ChatListView: View {
    @ObservedObject var viewModel: ChatListViewModel
    @State private var showingContacts = false

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                List {
                    // Pinned chats section
                    if !viewModel.pinnedChats.isEmpty {
                        Section {
                            ForEach(viewModel.pinnedChats) { chat in
                                NavigationLink(destination: ChatView(chat: chat, chatListVM: viewModel)) {
                                    ChatRowView(chat: chat)
                                }
                                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                    Button(role: .destructive) {
                                        viewModel.deleteChat(chat)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }

                                    Button {
                                        viewModel.archiveChat(chat)
                                    } label: {
                                        Label("Archive", systemImage: "archivebox")
                                    }
                                    .tint(.indigo)
                                }
                                .swipeActions(edge: .leading) {
                                    Button {
                                        viewModel.togglePin(for: chat)
                                    } label: {
                                        Label("Unpin", systemImage: "pin.slash")
                                    }
                                    .tint(.orange)

                                    Button {
                                        viewModel.markAsRead(chat)
                                    } label: {
                                        Label("Read", systemImage: "envelope.open")
                                    }
                                    .tint(AppTheme.primary)
                                }
                            }
                        } header: {
                            Text("PINNED")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.secondary)
                        }
                    }

                    // Regular chats section
                    Section {
                        ForEach(viewModel.unpinnedChats) { chat in
                            NavigationLink(destination: ChatView(chat: chat, chatListVM: viewModel)) {
                                ChatRowView(chat: chat)
                            }
                            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                Button(role: .destructive) {
                                    viewModel.deleteChat(chat)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }

                                Button {
                                    viewModel.archiveChat(chat)
                                } label: {
                                    Label("Archive", systemImage: "archivebox")
                                }
                                .tint(.indigo)
                            }
                            .swipeActions(edge: .leading) {
                                Button {
                                    viewModel.togglePin(for: chat)
                                } label: {
                                    Label("Pin", systemImage: "pin")
                                }
                                .tint(.orange)

                                Button {
                                    viewModel.markAsRead(chat)
                                } label: {
                                    Label("Read", systemImage: "envelope.open")
                                }
                                .tint(AppTheme.primary)
                            }
                        }
                    }
                }
                .listStyle(.plain)
                .searchable(text: $viewModel.searchText, prompt: "Search chats")

                // Floating action button
                Button {
                    showingContacts = true
                } label: {
                    Image(systemName: "plus.message.fill")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(width: 60, height: 60)
                        .background(
                            LinearGradient(
                                colors: [AppTheme.primary, AppTheme.primaryDark],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .clipShape(Circle())
                        .shadow(color: AppTheme.primary.opacity(0.4), radius: 8, x: 0, y: 4)
                }
                .padding(.trailing, 20)
                .padding(.bottom, 20)
            }
            .navigationTitle("Chats")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Edit") {}
                        .foregroundColor(AppTheme.primary)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Menu {
                        Button {
                            showingContacts = true
                        } label: {
                            Label("New Chat", systemImage: "square.and.pencil")
                        }
                        Button {} label: {
                            Label("New Group", systemImage: "person.3")
                        }
                        Button {} label: {
                            Label("Broadcast List", systemImage: "megaphone")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .foregroundColor(AppTheme.primary)
                    }
                }
            }
            .sheet(isPresented: $showingContacts) {
                ContactsView(chatListVM: viewModel)
            }
        }
    }
}

#Preview {
    ChatListView(viewModel: ChatListViewModel())
}
