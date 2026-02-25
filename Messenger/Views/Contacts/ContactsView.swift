import SwiftUI

struct ContactsView: View {
    @ObservedObject var chatListVM: ChatListViewModel
    @Environment(\.dismiss) var dismiss
    @State private var searchText = ""

    private let contacts = MockDataService.shared.contacts

    var filteredContacts: [User] {
        if searchText.isEmpty {
            return contacts
        }
        return contacts.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }

    var groupedContacts: [(String, [User])] {
        let grouped = Dictionary(grouping: filteredContacts) { contact -> String in
            String(contact.name.prefix(1).uppercased())
        }
        return grouped.sorted { $0.key < $1.key }
    }

    var body: some View {
        NavigationStack {
            List {
                // Quick actions
                Section {
                    HStack(spacing: 14) {
                        Image(systemName: "person.2.fill")
                            .font(.system(size: 18))
                            .foregroundColor(.white)
                            .frame(width: 40, height: 40)
                            .background(AppTheme.primary)
                            .clipShape(Circle())

                        Text("New Group")
                            .font(.system(size: 17))
                    }
                    .padding(.vertical, 2)

                    HStack(spacing: 14) {
                        Image(systemName: "person.badge.plus")
                            .font(.system(size: 18))
                            .foregroundColor(.white)
                            .frame(width: 40, height: 40)
                            .background(AppTheme.primary)
                            .clipShape(Circle())

                        Text("New Contact")
                            .font(.system(size: 17))
                    }
                    .padding(.vertical, 2)

                    HStack(spacing: 14) {
                        Image(systemName: "person.crop.rectangle.stack.fill")
                            .font(.system(size: 18))
                            .foregroundColor(.white)
                            .frame(width: 40, height: 40)
                            .background(AppTheme.primary)
                            .clipShape(Circle())

                        Text("New Community")
                            .font(.system(size: 17))
                    }
                    .padding(.vertical, 2)
                }

                // Contacts grouped alphabetically
                ForEach(groupedContacts, id: \.0) { letter, contactsInSection in
                    Section {
                        ForEach(contactsInSection) { contact in
                            Button {
                                let _ = chatListVM.createChat(with: contact)
                                dismiss()
                            } label: {
                                ContactRowView(contact: contact)
                            }
                            .buttonStyle(.plain)
                        }
                    } header: {
                        Text(letter)
                            .font(.system(size: 14, weight: .semibold))
                    }
                }
            }
            .listStyle(.insetGrouped)
            .searchable(text: $searchText, prompt: "Search contacts")
            .navigationTitle("New Chat")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .foregroundColor(AppTheme.primary)
                }
            }
        }
    }
}

// MARK: - Contact Row
struct ContactRowView: View {
    let contact: User

    var body: some View {
        HStack(spacing: 14) {
            ZStack(alignment: .bottomTrailing) {
                Text(contact.initials)
                    .avatarStyle(size: 44, color: contact.avatarColor)

                if contact.isOnline {
                    Circle()
                        .fill(Color.green)
                        .frame(width: 12, height: 12)
                        .overlay(
                            Circle()
                                .stroke(Color(.systemBackground), lineWidth: 2)
                        )
                        .offset(x: 2, y: 2)
                }
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(contact.name)
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(.primary)
                Text(contact.about)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContactsView(chatListVM: ChatListViewModel())
}
