import SwiftUI

struct StatusView: View {
    @ObservedObject var viewModel: StatusViewModel
    @State private var showingNewStatus = false
    @State private var selectedStatus: Status?

    var body: some View {
        NavigationStack {
            List {
                // My Status section
                Section {
                    HStack(spacing: 14) {
                        ZStack(alignment: .bottomTrailing) {
                            if let myStatus = viewModel.myStatus {
                                Text(myStatus.content.prefix(2).uppercased())
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(.white)
                                    .frame(width: 56, height: 56)
                                    .background(
                                        Circle()
                                            .fill(
                                                LinearGradient(
                                                    colors: [myStatus.backgroundColor, myStatus.backgroundColor.opacity(0.7)],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                )
                                            )
                                            .overlay(
                                                Circle()
                                                    .stroke(AppTheme.primary, lineWidth: 2.5)
                                            )
                                    )
                            } else {
                                Text(MockDataService.shared.currentUser.initials)
                                    .avatarStyle(size: 56, color: .teal)
                            }

                            Circle()
                                .fill(AppTheme.primary)
                                .frame(width: 22, height: 22)
                                .overlay(
                                    Image(systemName: "plus")
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundColor(.white)
                                )
                                .overlay(
                                    Circle()
                                        .stroke(Color(.systemBackground), lineWidth: 2)
                                )
                                .offset(x: 2, y: 2)
                        }

                        VStack(alignment: .leading, spacing: 3) {
                            Text("My Status")
                                .font(.system(size: 17, weight: .semibold))
                            Text(viewModel.myStatus != nil ? "Tap to view" : "Tap to add status update")
                                .font(.system(size: 14))
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                    .onTapGesture {
                        showingNewStatus = true
                    }
                }

                // Recent updates
                if !viewModel.recentStatuses.isEmpty {
                    Section {
                        ForEach(viewModel.recentStatuses) { status in
                            StatusRowView(status: status)
                                .onTapGesture {
                                    selectedStatus = status
                                    viewModel.markAsSeen(status)
                                }
                        }
                    } header: {
                        Text("RECENT UPDATES")
                            .font(.caption)
                            .fontWeight(.semibold)
                    }
                }

                // Viewed updates
                if !viewModel.viewedStatuses.isEmpty {
                    Section {
                        ForEach(viewModel.viewedStatuses) { status in
                            StatusRowView(status: status)
                                .onTapGesture {
                                    selectedStatus = status
                                }
                        }
                    } header: {
                        Text("VIEWED UPDATES")
                            .font(.caption)
                            .fontWeight(.semibold)
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Status")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingNewStatus = true
                    } label: {
                        Image(systemName: "camera.fill")
                            .foregroundColor(AppTheme.primary)
                    }
                }
            }
            .sheet(isPresented: $showingNewStatus) {
                NewStatusSheet(viewModel: viewModel)
            }
            .sheet(item: $selectedStatus) { status in
                StatusDetailView(status: status)
            }
        }
    }
}

// MARK: - Status Row
struct StatusRowView: View {
    let status: Status

    var body: some View {
        HStack(spacing: 14) {
            Text(status.user.initials)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
                .frame(width: 56, height: 56)
                .background(
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [status.user.avatarColor, status.user.avatarColor.opacity(0.7)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .overlay(
                            Circle()
                                .stroke(
                                    status.isSeen ? Color.secondary.opacity(0.3) : AppTheme.primary,
                                    lineWidth: 2.5
                                )
                                .padding(-2)
                        )
                )

            VStack(alignment: .leading, spacing: 3) {
                Text(status.user.name)
                    .font(.system(size: 17, weight: .semibold))
                Text(status.timeAgo)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

// MARK: - New Status Sheet
struct NewStatusSheet: View {
    @ObservedObject var viewModel: StatusViewModel
    @Environment(\.dismiss) var dismiss
    @State private var text = ""
    @State private var selectedColor: Color = .teal

    let colors: [Color] = [.teal, .purple, .orange, .pink, .indigo, .green, .red, .blue]

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()

                // Preview
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(
                            LinearGradient(
                                colors: [selectedColor, selectedColor.opacity(0.7)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(height: 280)
                        .shadow(color: selectedColor.opacity(0.3), radius: 10, x: 0, y: 5)

                    if text.isEmpty {
                        Text("Type your status...")
                            .font(.system(size: 24, weight: .semibold))
                            .foregroundColor(.white.opacity(0.6))
                    } else {
                        Text(text)
                            .font(.system(size: 24, weight: .semibold))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .padding(24)
                    }
                }
                .padding(.horizontal, 24)

                // Color picker
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(colors, id: \.self) { color in
                            Circle()
                                .fill(color)
                                .frame(width: 40, height: 40)
                                .overlay(
                                    Circle()
                                        .stroke(Color.white, lineWidth: selectedColor == color ? 3 : 0)
                                )
                                .shadow(color: color.opacity(0.4), radius: 3)
                                .onTapGesture {
                                    withAnimation { selectedColor = color }
                                }
                        }
                    }
                    .padding(.horizontal, 24)
                }

                // Text input
                TextField("What's on your mind?", text: $text, axis: .vertical)
                    .lineLimit(1...4)
                    .font(.system(size: 18))
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color(.systemGray6))
                    )
                    .padding(.horizontal, 24)

                Spacer()
            }
            .navigationTitle("New Status")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .foregroundColor(AppTheme.primary)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Post") {
                        if !text.isEmpty {
                            viewModel.addStatus(content: text, color: selectedColor)
                            dismiss()
                        }
                    }
                    .fontWeight(.semibold)
                    .foregroundColor(text.isEmpty ? .secondary : AppTheme.primary)
                    .disabled(text.isEmpty)
                }
            }
        }
    }
}

// MARK: - Status Detail
struct StatusDetailView: View {
    let status: Status
    @Environment(\.dismiss) var dismiss
    @State private var progress: CGFloat = 0

    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [status.backgroundColor, status.backgroundColor.opacity(0.7)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            // Content
            VStack {
                // Progress bar
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(Color.white.opacity(0.3))
                            .frame(height: 3)
                        Capsule()
                            .fill(Color.white)
                            .frame(width: geo.size.width * progress, height: 3)
                    }
                }
                .frame(height: 3)
                .padding(.horizontal)
                .padding(.top, 8)

                // Header
                HStack(spacing: 10) {
                    Text(status.user.initials)
                        .avatarStyle(size: 36, color: status.user.avatarColor)

                    VStack(alignment: .leading) {
                        Text(status.user.name)
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(.white)
                        Text(status.timeAgo)
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.7))
                    }

                    Spacer()

                    Button { dismiss() } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                    }
                }
                .padding(.horizontal)

                Spacer()

                Text(status.content)
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(40)

                Spacer()

                // Reply bar
                HStack {
                    HStack {
                        TextField("Reply...", text: .constant(""))
                            .foregroundColor(.white)
                        Image(systemName: "face.smiling")
                            .foregroundColor(.white.opacity(0.7))
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .stroke(Color.white.opacity(0.5), lineWidth: 1)
                    )
                }
                .padding(.horizontal)
                .padding(.bottom, 16)
            }
        }
        .onAppear {
            withAnimation(.linear(duration: 5)) {
                progress = 1.0
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                dismiss()
            }
        }
    }
}

#Preview {
    StatusView(viewModel: StatusViewModel())
}
