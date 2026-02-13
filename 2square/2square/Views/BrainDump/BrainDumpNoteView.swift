//
//  BrainDumpNoteView.swift
//  2square
//
//  Created by AI Dev Agent on 08/01/2026.
//

import SwiftUI

/// Note view displayed after Brain Dump submission
/// Shows AI summary, extracted tasks with checkboxes, and full transcript
struct BrainDumpNoteView: View {
    @StateObject private var viewModel: BrainDumpNoteViewModel
    @Environment(\.dismiss) private var dismiss

    init(brainDump: BrainDump, taskService: TaskServiceProtocol, onTasksCreated: @escaping () -> Void) {
        _viewModel = StateObject(wrappedValue: BrainDumpNoteViewModel(
            brainDump: brainDump,
            taskService: taskService,
            onTasksCreated: onTasksCreated
        ))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Theme.Spacing.lg) {
                // Date header
                dateHeader

                // AI Summary section
                if let summary = viewModel.brainDump.aiSummary {
                    summarySection(summary: summary)
                }

                // Extracted Tasks section with checkboxes
                if let tasks = viewModel.brainDump.aiExtractedTasks, !tasks.isEmpty {
                    tasksSection(tasks: tasks)
                }

                // Full Transcript section
                transcriptSection

                // Send to Prioritize button
                if viewModel.hasSelectedTasks {
                    sendToPrioritizeButton
                }
            }
            .padding(Theme.Spacing.md)
        }
        .background(Color.white)
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.body.weight(.medium))
                        .foregroundColor(Theme.Colors.textPrimary)
                }
            }
        }
        .alert("Error", isPresented: $viewModel.showError) {
            Button("OK", role: .cancel) {}
        } message: {
            if let error = viewModel.errorMessage {
                Text(error)
            }
        }
        .overlay {
            if viewModel.isProcessing {
                Color.black.opacity(0.3)
                    .ignoresSafeArea()
                    .overlay {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            .scaleEffect(1.5)
                    }
            }
        }
    }

    // MARK: - Date Header

    private var dateHeader: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("NOTE \(viewModel.formattedDate)")
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(Theme.Colors.textSecondary)
                .tracking(1)
        }
    }

    // MARK: - AI Summary Section

    private func summarySection(summary: String) -> some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
            Text("SUMMARY")
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(Theme.Colors.textSecondary)
                .tracking(1)

            // Parse summary into bullet points
            let bulletPoints = parseSummaryToBulletPoints(summary)
            VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                ForEach(bulletPoints, id: \.self) { point in
                    HStack(alignment: .top, spacing: Theme.Spacing.xs) {
                        Text("•")
                            .foregroundColor(Theme.Colors.textPrimary)
                        Text(point)
                            .font(Theme.Typography.body)
                            .foregroundColor(Theme.Colors.textPrimary)
                    }
                }
            }
        }
    }

    private func parseSummaryToBulletPoints(_ summary: String) -> [String] {
        // Split by sentences or existing bullet points
        let sentences = summary
            .components(separatedBy: CharacterSet(charactersIn: ".!?"))
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }

        return sentences
    }

    // MARK: - Tasks Section with Checkboxes

    private func tasksSection(tasks: [AIExtractedTask]) -> some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
            HStack {
                Text("TASKS")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(Theme.Colors.textSecondary)
                    .tracking(1)

                Spacer()

                Text("\(tasks.count) TASKS")
                    .font(.caption)
                    .foregroundColor(Theme.Colors.textSecondary)
            }

            VStack(spacing: Theme.Spacing.xs) {
                ForEach(tasks) { task in
                    TaskCheckboxRow(
                        task: task,
                        isSelected: viewModel.selectedTaskIds.contains(task.id),
                        onToggle: { viewModel.toggleTaskSelection(task.id) }
                    )
                }
            }
        }
    }

    // MARK: - Transcript Section

    private var transcriptSection: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
            Text("FULL TRANSCRIPT")
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(Theme.Colors.textSecondary)
                .tracking(1)

            Text(viewModel.brainDump.content)
                .font(Theme.Typography.body)
                .foregroundColor(Theme.Colors.textPrimary)
                .padding(Theme.Spacing.md)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: Theme.CornerRadius.medium)
                        .fill(Theme.Colors.backgroundSecondary)
                )
        }
    }

    // MARK: - Send to Prioritize Button

    private var sendToPrioritizeButton: some View {
        Button(action: {
            Task {
                await viewModel.sendSelectedTasksToPrioritize()
            }
        }) {
            HStack {
                Image(systemName: "arrow.right.circle.fill")
                Text("Add to Prioritize (\(viewModel.selectedTaskIds.count))")
                    .fontWeight(.semibold)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, Theme.Spacing.md)
            .background(
                RoundedRectangle(cornerRadius: Theme.CornerRadius.medium)
                    .fill(Theme.Colors.accent)
            )
        }
        .disabled(viewModel.isProcessing)
        .padding(.top, Theme.Spacing.md)
    }
}

// MARK: - Task Checkbox Row

struct TaskCheckboxRow: View {
    let task: AIExtractedTask
    let isSelected: Bool
    let onToggle: () -> Void

    var body: some View {
        Button(action: onToggle) {
            HStack(spacing: Theme.Spacing.sm) {
                // Checkbox
                Image(systemName: isSelected ? "checkmark.square.fill" : "square")
                    .font(.system(size: 22))
                    .foregroundColor(isSelected ? Theme.Colors.accent : Theme.Colors.textSecondary)

                // Task title
                Text(task.title)
                    .font(Theme.Typography.body)
                    .foregroundColor(Theme.Colors.textPrimary)
                    .multilineTextAlignment(.leading)

                Spacer()
            }
            .padding(.vertical, Theme.Spacing.xs)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Preview

#Preview("Brain Dump Note") {
    NavigationView {
        BrainDumpNoteView(
            brainDump: BrainDump(
                id: UUID(),
                content: "Cześć, nagrywam to, bo mam kilka myśli dotyczących przyszłego tygodnia. Musimy koniecznie zamknąć ten raport kwartalny. Marek obiecał, że podeśle dane do poniedziałku rano. Może warto się spotkać z zespołem kreatywnym w sprawie brandingu - trzeba przygotować prezentację na czwartek.",
                inputType: .voice,
                duration: 45.0,
                createdAt: Date(),
                updatedAt: nil,
                userId: "preview",
                extractedTasksCount: 3,
                aiSummary: "Finalizacja raportu kwartalnego i kontakt z Markiem. Spotkanie z zespołem kreatywnym w sprawie brandingu.",
                aiExtractedTasks: [
                    AIExtractedTask(title: "Zadzwonić do Marka w sprawie raportu", priority: 1),
                    AIExtractedTask(title: "Spotkanie z zespołem kreatywnym", priority: 2),
                    AIExtractedTask(title: "Przygotować prezentację na czwartek", priority: 2)
                ],
                aiProcessedAt: Date()
            ),
            taskService: MockTaskService(),
            onTasksCreated: {}
        )
    }
}
