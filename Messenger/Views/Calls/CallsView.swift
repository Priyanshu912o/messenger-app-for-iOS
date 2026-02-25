import SwiftUI

struct CallsView: View {
    @ObservedObject var viewModel: CallsViewModel

    var body: some View {
        NavigationStack {
            List {
                // Filter
                Section {
                    Picker("Filter", selection: $viewModel.showMissedOnly) {
                        Text("All").tag(false)
                        Text("Missed").tag(true)
                    }
                    .pickerStyle(.segmented)
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                }

                // Call list
                Section {
                    if viewModel.filteredCalls.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "phone.badge.checkmark")
                                .font(.system(size: 50))
                                .foregroundColor(.secondary)
                            Text("No \(viewModel.showMissedOnly ? "missed " : "")calls")
                                .font(.system(size: 17))
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 60)
                        .listRowBackground(Color.clear)
                    } else {
                        ForEach(viewModel.filteredCalls) { call in
                            CallRowView(call: call)
                                .swipeActions {
                                    Button(role: .destructive) {
                                        viewModel.deleteCall(call)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Calls")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {} label: {
                        Image(systemName: "phone.badge.plus")
                            .foregroundColor(AppTheme.primary)
                    }
                }
            }
        }
    }
}

// MARK: - Call Row
struct CallRowView: View {
    let call: CallRecord

    var body: some View {
        HStack(spacing: 14) {
            // Avatar
            Text(call.contact.initials)
                .avatarStyle(size: 48, color: call.contact.avatarColor)

            // Call info
            VStack(alignment: .leading, spacing: 4) {
                Text(call.contact.name)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(call.direction == .missed ? .red : .primary)

                HStack(spacing: 6) {
                    Image(systemName: call.direction.icon)
                        .font(.system(size: 13))
                        .foregroundColor(call.direction.color)

                    Text(call.timestamp.chatTimeString())
                        .font(.system(size: 14))
                        .foregroundColor(.secondary)

                    if let _ = call.duration {
                        Text("•")
                            .foregroundColor(.secondary)
                        Text(call.durationText)
                            .font(.system(size: 14))
                            .foregroundColor(.secondary)
                    }
                }
            }

            Spacer()

            // Call type button
            Button {} label: {
                Image(systemName: call.callType.rawValue)
                    .font(.system(size: 18))
                    .foregroundColor(AppTheme.primary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    CallsView(viewModel: CallsViewModel())
}
