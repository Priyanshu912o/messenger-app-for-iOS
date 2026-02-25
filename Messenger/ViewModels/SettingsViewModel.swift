import Foundation
import SwiftUI

class SettingsViewModel: ObservableObject {
    @Published var currentUser: User
    @Published var notificationsEnabled: Bool = true
    @Published var readReceipts: Bool = true
    @Published var lastSeenVisible: Bool = true
    @Published var darkModeEnabled: Bool = false
    @Published var fontSize: Double = 16
    @Published var chatWallpaper: String = "default"

    init() {
        self.currentUser = MockDataService.shared.currentUser
    }

    func updateName(_ name: String) {
        currentUser.name = name
    }

    func updateAbout(_ about: String) {
        currentUser.about = about
    }

    var storageUsed: String {
        "1.2 GB"
    }

    var appVersion: String {
        "1.0.0"
    }
}
