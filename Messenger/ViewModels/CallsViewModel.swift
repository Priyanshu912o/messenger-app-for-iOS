import Foundation

class CallsViewModel: ObservableObject {
    @Published var calls: [CallRecord] = []
    @Published var showMissedOnly: Bool = false

    private let dataService = MockDataService.shared

    init() {
        loadCalls()
    }

    func loadCalls() {
        calls = dataService.callHistory
    }

    var filteredCalls: [CallRecord] {
        if showMissedOnly {
            return calls.filter { $0.direction == .missed }
        }
        return calls
    }

    func deleteCall(_ call: CallRecord) {
        calls.removeAll { $0.id == call.id }
    }

    func clearAllCalls() {
        calls.removeAll()
    }
}
