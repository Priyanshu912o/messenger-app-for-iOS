import SwiftUI

struct SettingsView: View {
    @ObservedObject var viewModel: SettingsViewModel

    var body: some View {
        NavigationStack {
            List {
                // Profile section
                Section {
                    HStack(spacing: 16) {
                        Text(viewModel.currentUser.initials)
                            .avatarStyle(size: 70, color: viewModel.currentUser.avatarColor)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(viewModel.currentUser.name)
                                .font(.system(size: 22, weight: .bold))
                            Text(viewModel.currentUser.about)
                                .font(.system(size: 15))
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 8)
                }

                // Account section
                Section {
                    SettingsRow(icon: "key.fill", iconColor: .blue, title: "Account")
                    SettingsRow(icon: "lock.fill", iconColor: .teal, title: "Privacy")
                    SettingsRow(icon: "checkmark.shield.fill", iconColor: .green, title: "Security")
                }

                // Preferences
                Section {
                    Toggle(isOn: $viewModel.notificationsEnabled) {
                        SettingsRowContent(icon: "bell.fill", iconColor: .red, title: "Notifications")
                    }
                    .tint(AppTheme.primary)

                    Toggle(isOn: $viewModel.readReceipts) {
                        SettingsRowContent(icon: "checkmark.circle.fill", iconColor: .blue, title: "Read Receipts")
                    }
                    .tint(AppTheme.primary)

                    Toggle(isOn: $viewModel.lastSeenVisible) {
                        SettingsRowContent(icon: "eye.fill", iconColor: .purple, title: "Last Seen")
                    }
                    .tint(AppTheme.primary)
                }

                // App section
                Section {
                    SettingsRow(icon: "bubble.left.and.exclamationmark.bubble.right.fill", iconColor: .orange, title: "Chats")
                    SettingsRow(icon: "internaldrive.fill", iconColor: .green, title: "Storage and Data", subtitle: viewModel.storageUsed)
                    SettingsRow(icon: "paintbrush.fill", iconColor: .purple, title: "Appearance")
                }

                // Help section
                Section {
                    SettingsRow(icon: "questionmark.circle.fill", iconColor: .blue, title: "Help")
                    SettingsRow(icon: "heart.fill", iconColor: .red, title: "Tell a Friend")
                }

                // App info
                Section {
                    HStack {
                        Spacer()
                        VStack(spacing: 4) {
                            Text("Messenger")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.secondary)
                            Text("Version \(viewModel.appVersion)")
                                .font(.system(size: 12))
                                .foregroundColor(.secondary.opacity(0.7))
                        }
                        Spacer()
                    }
                    .listRowBackground(Color.clear)
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Settings")
        }
    }
}

// MARK: - Settings Row
struct SettingsRow: View {
    let icon: String
    let iconColor: Color
    let title: String
    var subtitle: String? = nil

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 15))
                .foregroundColor(.white)
                .frame(width: 30, height: 30)
                .background(
                    RoundedRectangle(cornerRadius: 7)
                        .fill(iconColor)
                )

            Text(title)
                .font(.system(size: 17))

            Spacer()

            if let subtitle = subtitle {
                Text(subtitle)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 2)
    }
}

// MARK: - Settings Row Content (for Toggle)
struct SettingsRowContent: View {
    let icon: String
    let iconColor: Color
    let title: String

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 15))
                .foregroundColor(.white)
                .frame(width: 30, height: 30)
                .background(
                    RoundedRectangle(cornerRadius: 7)
                        .fill(iconColor)
                )

            Text(title)
                .font(.system(size: 17))
        }
    }
}

#Preview {
    SettingsView(viewModel: SettingsViewModel())
}
