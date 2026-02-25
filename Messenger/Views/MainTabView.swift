import SwiftUI

struct MainTabView: View {
    @StateObject private var chatListVM = ChatListViewModel()
    @StateObject private var statusVM = StatusViewModel()
    @StateObject private var callsVM = CallsViewModel()
    @StateObject private var settingsVM = SettingsViewModel()
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            ChatListView(viewModel: chatListVM)
                .tabItem {
                    Label("Chats", systemImage: "message.fill")
                }
                .badge(chatListVM.totalUnreadCount)
                .tag(0)

            StatusView(viewModel: statusVM)
                .tabItem {
                    Label("Status", systemImage: "circle.dashed")
                }
                .tag(1)

            CallsView(viewModel: callsVM)
                .tabItem {
                    Label("Calls", systemImage: "phone.fill")
                }
                .tag(2)

            SettingsView(viewModel: settingsVM)
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(3)
        }
        .tint(AppTheme.primary)
    }
}

#Preview {
    MainTabView()
}
