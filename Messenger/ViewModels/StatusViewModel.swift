import Foundation
import SwiftUI

class StatusViewModel: ObservableObject {
    @Published var statuses: [Status] = []
    @Published var myStatus: Status?
    @Published var newStatusText: String = ""
    @Published var showingNewStatus: Bool = false

    private let dataService = MockDataService.shared

    init() {
        loadStatuses()
    }

    func loadStatuses() {
        statuses = dataService.statuses
    }

    var recentStatuses: [Status] {
        statuses.filter { !$0.isSeen }
    }

    var viewedStatuses: [Status] {
        statuses.filter { $0.isSeen }
    }

    func addStatus(content: String, color: Color) {
        let status = Status(
            user: dataService.currentUser,
            timestamp: Date(),
            content: content,
            backgroundColor: color
        )
        myStatus = status
        showingNewStatus = false
        newStatusText = ""
    }

    func markAsSeen(_ status: Status) {
        if let index = statuses.firstIndex(where: { $0.id == status.id }) {
            statuses[index].isSeen = true
        }
    }
}
