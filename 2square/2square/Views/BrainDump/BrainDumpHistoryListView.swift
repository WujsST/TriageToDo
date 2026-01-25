//
//  BrainDumpHistoryListView.swift
//  2square
//
//  Created by UX Designer Agent on 31/12/2024.
//

import SwiftUI
import Combine

@MainActor
class BrainDumpHistoryViewModel: ObservableObject {
    @Published var brainDumps: [BrainDump] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let repository = BrainDumpRepository()

    func loadBrainDumps() async {
        isLoading = true
        defer { isLoading = false }

        do {
            let authService = AuthService(supabase: SupabaseClientProvider.shared.client)
            guard let user = try await authService.getCurrentUser() else {
                errorMessage = "User not authenticated"
                return
            }

            brainDumps = try await repository.fetchAllBrainDumps(for: user.id.uuidString)
        } catch {
            errorMessage = "Failed to load brain dumps: \(error.localizedDescription)"
        }
    }

    func deleteBrainDump(_ brainDump: BrainDump) async {
        do {
            try await repository.deleteBrainDump(id: brainDump.id)
            brainDumps.removeAll { $0.id == brainDump.id }
        } catch {
            errorMessage = "Failed to delete: \(error.localizedDescription)"
        }
    }
}

struct BrainDumpHistoryListView: View {
    @StateObject private var viewModel = BrainDumpHistoryViewModel()
    @State private var brainDumpToDelete: BrainDump?
    @State private var showDeleteConfirmation = false
    @State private var selectedBrainDump: BrainDump?
    @Environment(\.dismiss) private var dismiss
    private let taskService: TaskServiceProtocol

    init(taskService: TaskServiceProtocol) {
        self.taskService = taskService
    }

    var body: some View {
        Group {
            if viewModel.isLoading && viewModel.brainDumps.isEmpty {
                ProgressView("Loading...")
            } else if viewModel.brainDumps.isEmpty {
                emptyState
            } else {
                brainDumpList
            }
        }
        .navigationTitle("Notes")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Done") {
                    dismiss()
                }
            }
        }
        .task {
            await viewModel.loadBrainDumps()
        }
        .refreshable {
            await viewModel.loadBrainDumps()
        }
        .alert("Delete Brain Dump?", isPresented: $showDeleteConfirmation, presenting: brainDumpToDelete) { brainDump in
            Button("Cancel", role: .cancel) {
                brainDumpToDelete = nil
            }
            Button("Delete", role: .destructive) {
                Task {
                    await viewModel.deleteBrainDump(brainDump)
                    UIImpactFeedbackGenerator(style: .light).impactOccurred()
                    brainDumpToDelete = nil
                }
            }
        } message: { _ in
            Text("This action cannot be undone.")
        }
    }

    // MARK: - Brain Dump List

    private var brainDumpList: some View {
        List {
            ForEach(viewModel.brainDumps) { brainDump in
                Button {
                    selectedBrainDump = brainDump
                } label: {
                    BrainDumpListItem(brainDump: brainDump)
                }
                .buttonStyle(.plain)
                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                    Button(role: .destructive) {
                        brainDumpToDelete = brainDump
                        showDeleteConfirmation = true
                    } label: {
                        Label("Delete", systemImage: "trash.fill")
                    }
                }
            }
        }
        .listStyle(.plain)
        .navigationDestination(item: $selectedBrainDump) { brainDump in
            BrainDumpNoteView(
                brainDump: brainDump,
                taskService: taskService,
                onTasksCreated: {
                    selectedBrainDump = nil
                }
            )
        }
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "doc.text")
                .font(.system(size: 64))
                .foregroundColor(.gray.opacity(0.5))

            Text("No Brain Dumps Yet")
                .font(.title2)
                .fontWeight(.semibold)

            Text("Start capturing your thoughts with the mic button")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - List Item Component

struct BrainDumpListItem: View {
    let brainDump: BrainDump

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Preview text (first 80 characters)
            Text(brainDump.content.prefix(80) + (brainDump.content.count > 80 ? "..." : ""))
                .font(.body)
                .lineLimit(2)

            HStack(spacing: 8) {
                // Timestamp
                Text(relativeTimeString(from: brainDump.createdAt))
                    .font(.caption)
                    .foregroundColor(.secondary)

                Text("•")
                    .font(.caption)
                    .foregroundColor(.secondary)

                // Input type icon
                Image(systemName: brainDump.inputType == .voice ? "mic.fill" : "text.alignleft")
                    .font(.caption)
                    .foregroundColor(.secondary)

                // Duration for voice
                if brainDump.inputType == .voice, let duration = brainDump.duration {
                    Text(formatDuration(duration))
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                // Tasks count
                if brainDump.extractedTasksCount > 0 {
                    Text("•")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text("\(brainDump.extractedTasksCount) tasks")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.vertical, 8)
    }

    private func relativeTimeString(from date: Date) -> String {
        let now = Date()
        let interval = now.timeIntervalSince(date)

        if interval < 60 {
            return "Just now"
        } else if interval < 3600 {
            let minutes = Int(interval / 60)
            return "\(minutes) min ago"
        } else if interval < 86400 {
            let hours = Int(interval / 3600)
            return "\(hours) hour\(hours == 1 ? "" : "s") ago"
        } else if interval < 604800 {
            let days = Int(interval / 86400)
            if days == 1 {
                return "Yesterday"
            }
            return "\(days) days ago"
        } else {
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            formatter.timeStyle = .none
            return formatter.string(from: date)
        }
    }

    private func formatDuration(_ seconds: TimeInterval) -> String {
        let mins = Int(seconds) / 60
        let secs = Int(seconds) % 60
        return String(format: "%d:%02d", mins, secs)
    }
}

// MARK: - Preview

struct BrainDumpHistoryListView_Previews: PreviewProvider {
    static var previews: some View {
        BrainDumpHistoryListView(taskService: MockTaskService())
    }
}
