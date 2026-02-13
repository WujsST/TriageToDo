//
//  BrainDumpDetailView.swift
//  2square
//
//  Created by UX Designer Agent on 31/12/2024.
//

import SwiftUI
import Combine

@MainActor
class BrainDumpDetailViewModel: ObservableObject {
    @Published var brainDump: BrainDump
    @Published var editedContent: String
    @Published var isEditing = false
    @Published var isSaving = false
    @Published var isAnalyzing = false
    @Published var errorMessage: String?
    @Published var showSuccessMessage = false

    private let repository = BrainDumpRepository()
    private let aiService = BrainDumpAIService()
    @Published var isOnline: Bool = false

    init(brainDump: BrainDump) {
        self.brainDump = brainDump
        self.editedContent = brainDump.content
        
        // Check network and auto-analyze if needed
        Task {
            await checkNetworkAndAnalyze()
        }
    }
    
    private func checkNetworkAndAnalyze() async {
        isOnline = NetworkMonitor.shared.isConnected
        
        // Don't auto-analyze if user is editing
        guard !isEditing else { return }
        
        // Auto-analyze if online and not yet processed
        if brainDump.needsAIProcessing {
            await analyzeWithAI()
        }
    }

    func analyzeWithAI() async {
        // Don't analyze while editing
        guard !isEditing else { return }
        
        isAnalyzing = true
        defer { isAnalyzing = false }

        do {
            let result = try await aiService.processNote(content: brainDump.content)
            
            // Don't update if user started editing during analysis
            guard !isEditing else { return }
            
            // Save to database
            let updated = try await repository.updateAIResults(
                id: brainDump.id,
                summary: result.summary,
                extractedTasks: result.extractedTasks
            )
            
            brainDump = updated
            showSuccessMessage = true
            
            Task {
                try? await Task.sleep(nanoseconds: 2_000_000_000)
                showSuccessMessage = false
            }
        } catch {
            errorMessage = "Failed to analyze: \(error.localizedDescription)"
        }
    }

    func saveChanges() async {
        guard editedContent != brainDump.content else {
            isEditing = false
            return
        }

        isSaving = true
        defer { isSaving = false }

        do {
            let updated = try await repository.updateBrainDump(
                id: brainDump.id,
                content: editedContent
            )
            brainDump = updated
            isEditing = false
            showSuccessMessage = true

            // Hide success message after 2 seconds
            Task {
                try? await Task.sleep(nanoseconds: 2_000_000_000)
                showSuccessMessage = false
            }
        } catch {
            errorMessage = "Failed to save: \(error.localizedDescription)"
        }
    }

    func cancelEditing() {
        editedContent = brainDump.content
        isEditing = false
    }
}

struct BrainDumpDetailView: View {
    @StateObject private var viewModel: BrainDumpDetailViewModel
    @Environment(\.dismiss) private var dismiss
    @FocusState private var isTextEditorFocused: Bool

    init(brainDump: BrainDump) {
        _viewModel = StateObject(wrappedValue: BrainDumpDetailViewModel(brainDump: brainDump))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Metadata section
                metadataSection

                // AI Summary (if available)
                summarySection
                
                // Editable content section
                contentSection

                // AI Analysis button (show if not yet processed)
                if viewModel.brainDump.aiProcessedAt == nil {
                    analyzeButton
                }

                // Extracted tasks section
                extractedTasksSection
            }
            .padding()
        }
        .navigationTitle("Brain Dump")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                if viewModel.isEditing {
                    HStack(spacing: 12) {
                        Button("Cancel") {
                            viewModel.cancelEditing()
                            isTextEditorFocused = false
                        }
                        .foregroundColor(.red)

                        Button("Save") {
                            Task {
                                await viewModel.saveChanges()
                                isTextEditorFocused = false
                            }
                        }
                        .fontWeight(.semibold)
                        .disabled(viewModel.isSaving)
                    }
                } else {
                    Button("Edit") {
                        viewModel.isEditing = true
                        isTextEditorFocused = true
                    }
                }
            }
        }
        .overlay(alignment: .top) {
            if viewModel.showSuccessMessage {
                successBanner
                    .transition(.move(edge: .top).combined(with: .opacity))
            }
        }
        .alert("Error", isPresented: .init(
            get: { viewModel.errorMessage != nil },
            set: { if !$0 { viewModel.errorMessage = nil } }
        )) {
            Button("OK", role: .cancel) {
                viewModel.errorMessage = nil
            }
        } message: {
            if let error = viewModel.errorMessage {
                Text(error)
            }
        }
    }

    // MARK: - Metadata Section

    private var metadataSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 12) {
                // Input type icon
                Image(systemName: viewModel.brainDump.inputType == .voice ? "mic.fill" : "text.alignleft")
                    .font(.body)
                    .foregroundColor(.blue)

                // Timestamp
                Text(formatDate(viewModel.brainDump.createdAt))
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                // Duration for voice
                if viewModel.brainDump.inputType == .voice,
                   let duration = viewModel.brainDump.duration {
                    Text("•")
                        .foregroundColor(.secondary)
                    Text(formatDuration(duration))
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                Spacer()
            }

            // Last updated
            if let updatedAt = viewModel.brainDump.updatedAt {
                Text("Last edited: \(formatDate(updatedAt))")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(uiColor: .systemGray6))
        )
    }

    // MARK: - Content Section

    private var contentSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Note")
                    .font(.headline)
                    .foregroundColor(.primary)

                Spacer()

                if viewModel.isSaving {
                    ProgressView()
                        .scaleEffect(0.8)
                }
            }

            if viewModel.isEditing {
                TextEditor(text: $viewModel.editedContent)
                    .focused($isTextEditorFocused)
                    .font(.body)
                    .frame(minHeight: 300)
                    .padding(12)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(uiColor: .systemBackground))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.blue, lineWidth: 2)
                    )
            } else {
                Text(viewModel.brainDump.content)
                    .font(.body)
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(uiColor: .systemGray6))
                    )
            }
        }
    }

    // MARK: - AI Analysis Button

    private var analyzeButton: some View {
        Button(action: {
            Task {
                await viewModel.analyzeWithAI()
            }
        }) {
            HStack {
                if viewModel.isAnalyzing {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        .scaleEffect(0.8)
                    Text("Analyzing...")
                        .font(.headline)
                        .foregroundColor(.white)
                } else {
                    Image(systemName: "wand.and.stars")
                        .font(.headline)
                    Text("Analyze with AI")
                        .font(.headline)
                        .fontWeight(.semibold)
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(viewModel.isAnalyzing ? Color.gray : Color.blue)
            )
            .foregroundColor(.white)
        }
        .disabled(viewModel.isAnalyzing || viewModel.isEditing)
    }

    // MARK: - AI Summary Section
    
    @ViewBuilder
    private var summarySection: some View {
        if let summary = viewModel.brainDump.aiSummary {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: "sparkles")
                        .foregroundColor(.purple)
                    Text("AI Summary")
                        .font(.headline)
                        .foregroundColor(.primary)
                }

                Text(summary)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.purple.opacity(0.1))
                    )
            }
        }
    }

    // MARK: - Extracted Tasks Section

    @ViewBuilder
    private var extractedTasksSection: some View {
        if let tasks = viewModel.brainDump.aiExtractedTasks, !tasks.isEmpty {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: "list.bullet.clipboard")
                        .foregroundColor(.blue)
                    Text("Extracted Tasks")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Spacer()
                    
                    Text("\(tasks.count) tasks")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                VStack(spacing: 8) {
                    ForEach(tasks) { task in
                        HStack(alignment: .top, spacing: 12) {
                            // Priority badge
                            priorityBadge(task.priority)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(task.title)
                                    .font(.body)
                                    .foregroundColor(.primary)
                                
                                if let rationale = task.rationale {
                                    Text(rationale)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                            
                            Spacer()
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color(uiColor: .systemGray6))
                        )
                    }
                }
            }
        }
    }
    
    private func priorityBadge(_ priority: Int) -> some View {
        let color: Color = {
            switch priority {
            case 1: return .red
            case 2: return .orange
            case 3: return .blue
            default: return .gray
            }
        }()
        
        return Text("P\(priority)")
            .font(.caption)
            .fontWeight(.bold)
            .foregroundColor(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(
                RoundedRectangle(cornerRadius: 6)
                    .fill(color)
            )
    }

    // MARK: - Success Banner

    private var successBanner: some View {
        HStack {
            Image(systemName: "checkmark.circle.fill")
                .foregroundColor(.white)
            Text("Changes saved")
                .font(.subheadline)
                .foregroundColor(.white)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.green)
        )
        .padding()
        .shadow(radius: 10)
    }

    // MARK: - Helper Functions

    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }

    private func formatDuration(_ seconds: TimeInterval) -> String {
        let mins = Int(seconds) / 60
        let secs = Int(seconds) % 60
        return String(format: "%d:%02d", mins, secs)
    }
}

// MARK: - Preview

struct BrainDumpDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            BrainDumpDetailView(
                brainDump: BrainDump(
                    id: UUID(),
                    content: "This is a sample brain dump note with some content that the user typed or dictated. It can be quite long and contain multiple paragraphs.\n\nThis is the second paragraph to show how longer notes look.",
                    inputType: .voice,
                    duration: 125.5,
                    createdAt: Date().addingTimeInterval(-3600),
                    updatedAt: Date().addingTimeInterval(-1800),
                    userId: "preview-user",
                    extractedTasksCount: 3,
                    aiSummary: nil,
                    aiExtractedTasks: nil,
                    aiProcessedAt: nil
                )
            )
        }
    }
}
