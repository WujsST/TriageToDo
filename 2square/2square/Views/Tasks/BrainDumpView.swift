//
//  BrainDumpView.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import SwiftUI

struct BrainDumpView: View {
    @StateObject private var viewModel: BrainDumpViewModel
    @StateObject private var monetizationService: MonetizationService
    @Environment(\.dismiss) private var dismiss

    // Navigation state for menu items
    @State private var showSettings = false
    @State private var showNotes = false
    @State private var showStats = false

    private let taskService: TaskServiceProtocol

    init(taskService: TaskServiceProtocol, monetizationService: MonetizationService? = nil) {
        self.taskService = taskService
        let authService = AuthService(supabase: SupabaseClientProvider.shared.client)
        let monetization = monetizationService ?? MonetizationService(authService: authService)
        _monetizationService = StateObject(wrappedValue: monetization)
        _viewModel = StateObject(wrappedValue: BrainDumpViewModel(taskService: taskService, monetizationService: monetization))
    }

    var body: some View {
        VStack(spacing: 0) {
            // Mode Selector
            modePicker

            // Content Area
            TabView(selection: $viewModel.inputMode) {
                textInputView
                    .tag(InputMode.text)

                voiceInputView
                    .tag(InputMode.voice)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            // Submit Button
            submitButton
        }
            .navigationTitle("Brain Dump")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Menu {
                        Button {
                            showSettings = true
                        } label: {
                            Label("Settings", systemImage: "gearshape")
                        }

                        Button {
                            showNotes = true
                        } label: {
                            Label("Notes", systemImage: "doc.text")
                        }

                        Button {
                            showStats = true
                        } label: {
                            Label("Statistics", systemImage: "chart.bar")
                        }
                    } label: {
                        Image(systemName: "line.3.horizontal")
                            .font(.title2)
                            .foregroundColor(.black)
                    }
                }
            }
            .alert(viewModel.errorMessage ?? "Error", isPresented: $viewModel.showAlert) {
                Button("OK", role: .cancel) {}
            }
            .task {
                do {
                    await monetizationService.loadUserSubscription()
                } catch {
                    // Fallback to Free tier on error - user still has basic functionality
                    print("Failed to load subscription: \(error.localizedDescription)")
                    // Error is non-fatal, defaults handled in MonetizationService
                }
            }
            .sheet(isPresented: $viewModel.showUpgradePrompt) {
                UpgradePromptView(
                    message: viewModel.upgradePromptMessage,
                    currentTier: monetizationService.currentTier,
                    onDismiss: {
                        viewModel.showUpgradePrompt = false
                    },
                    onUpgrade: {
                        // TODO: Navigate to subscription management (Story 7.2)
                        viewModel.showUpgradePrompt = false
                    }
                )
                .presentationDetents([.large])
            }
            .overlay(
                // Time Warning Overlay
                Group {
                    if viewModel.showTimeWarning && viewModel.isRecording {
                        VStack {
                            HStack {
                                Image(systemName: "clock.badge.exclamationmark")
                                    .foregroundColor(.orange)
                                Text("Approaching time limit")
                                    .font(.caption)
                                    .foregroundColor(.orange)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color.orange.opacity(0.2))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(Color.orange, lineWidth: 1)
                                    )
                            )
                            .padding(.top, 50)
                            Spacer()
                        }
                    }
                }
            )
            .sheet(isPresented: $viewModel.showNoteView) {
                if let brainDump = viewModel.savedBrainDump {
                    NavigationView {
                        BrainDumpNoteView(
                            brainDump: brainDump,
                            taskService: taskService,
                            onTasksCreated: {
                                viewModel.showNoteView = false
                                // Tasks created - user can go to Prioritize tab
                            }
                        )
                    }
                }
            }
            .sheet(isPresented: $showSettings) {
                NavigationView {
                    SettingsView()
                }
            }
            .sheet(isPresented: $showNotes) {
                NavigationView {
                    BrainDumpHistoryListView()
                }
            }
            .sheet(isPresented: $showStats) {
                NavigationView {
                    StatsView(
                        taskService: taskService,
                        timeTrackingService: TimeTrackingService()
                    )
                }
            }
    }

    // MARK: - Mode Picker

    private var modePicker: some View {
        Picker("Input Mode", selection: $viewModel.inputMode) {
            ForEach(InputMode.allCases, id: \.self) { mode in
                Image(systemName: mode.icon)
                    .tag(mode)
            }
        }
        .pickerStyle(.segmented)
        .padding()
    }

    // MARK: - Text Input View

    private var textInputView: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Draft Saved Indicator
            if viewModel.draftSaved {
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                    Text("Draft saved")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .transition(.opacity)
            }

            // Text Editor
            TextEditor(text: $viewModel.textInput)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .overlay(
                    Group {
                        if viewModel.textInput.isEmpty {
                            Text("What's on your mind? List tasks, ideas, or anything...")
                                .foregroundColor(.secondary)
                                .padding(.top, 8)
                                .padding(.leading, 5)
                                .allowsHitTesting(false)
                        }
                    },
                    alignment: .topLeading
                )
                .scrollContentBackground(.hidden)
                .onChange(of: viewModel.textInput) { _, newValue in
                    // Enforce max length
                    if newValue.count > 5000 {
                        viewModel.textInput = String(newValue.prefix(5000))
                    }
                }

            // Character Counter
            HStack {
                Spacer()
                Text(viewModel.characterCountText)
                    .font(.caption)
                    .foregroundColor(viewModel.characterCount > 4900 ? .red : .secondary)
            }

            // Validation Message
            if !viewModel.textInput.isEmpty && !viewModel.isTextValid {
                Label("Enter at least 10 characters to continue", systemImage: "info.circle")
                    .font(.caption)
                    .foregroundColor(.orange)
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }

    // MARK: - Voice Input View

    private var voiceInputView: some View {
        VStack(spacing: 24) {
            // Usage Indicator - Show minutes AND dumps
            VStack(alignment: .leading, spacing: 4) {
                if let remainingMinutes = monetizationService.remainingVoiceMinutesThisMonth {
                    HStack {
                        Image(systemName: "clock")
                        Text("\(Int(remainingMinutes)) minutes remaining this month")
                            .font(.caption)
                            .foregroundColor(remainingMinutes <= 10 ? .orange : .secondary)
                        Spacer()
                    }
                }

                if let remainingDumps = monetizationService.remainingVoiceDumps {
                    HStack {
                        Image(systemName: "waveform")
                        Text("\(remainingDumps) voice dumps remaining this month")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                        Spacer()
                    }
                }
            }
            .padding(.horizontal)
            .padding(.top, 8)

            Spacer()

            // Recording Status
            if viewModel.isRecording {
                VStack(spacing: 12) {
                    // Pulsing Circle Animation
                    Circle()
                        .fill(Color.red.opacity(0.3))
                        .frame(width: 120, height: 120)
                        .overlay(
                            Circle()
                                .fill(Color.red)
                                .frame(width: 80, height: 80)
                        )
                        .scaleEffect(viewModel.isRecording ? 1.1 : 1.0)
                        .animation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true), value: viewModel.isRecording)

                    Text("Recording...")
                        .font(.headline)
                        .foregroundColor(.red)
                }
            } else if viewModel.audioFileURL != nil {
                VStack(spacing: 12) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 64))
                        .foregroundColor(.green)

                    Text("Recording Complete")
                        .font(.headline)
                }
            } else {
                Button(action: {
                    Task {
                        await viewModel.startRecording()
                    }
                }) {
                    VStack(spacing: 12) {
                        Image(systemName: "mic.circle.fill")
                            .font(.system(size: 100))
                            .foregroundColor(.blue)

                        Text("Tap to start recording")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
            }

            // Duration Display with Progress
            if viewModel.recordingDuration > 0 {
                VStack(spacing: 8) {
                    Text(viewModel.recordingDurationText)
                        .font(.system(size: 48, weight: .bold, design: .monospaced))
                        .foregroundColor(.primary)

                    // Progress bar to session limit
                    let maxDuration = monetizationService.currentTier.maxVoiceDumpDuration
                    let progress = min(viewModel.recordingDuration / maxDuration, 1.0)

                    VStack(spacing: 4) {
                        ProgressView(value: progress)
                            .progressViewStyle(.linear)
                            .tint(progress >= 0.8 ? .orange : .blue)
                            .scaleEffect(x: 1, y: 2, anchor: .center)

                        Text("Session limit: \(Int(maxDuration / 60)) min")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: 200)
                }
            }

            Spacer()

            // Recording Controls
            VStack(spacing: 16) {
                if viewModel.isRecording {
                    // Stop Recording Button (only show during recording)
                    Button(action: {
                        Task {
                            await viewModel.stopRecording()
                        }
                    }) {
                        HStack {
                            Image(systemName: "stop.fill")
                            Text("Stop Recording")
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.red)
                        .cornerRadius(12)
                    }
                } else if viewModel.audioFileURL != nil {
                    // Delete Control
                    Button(action: {
                        viewModel.clearRecording()
                    }) {
                        HStack {
                            Image(systemName: "trash.fill")
                            Text("Delete")
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.red)
                        .cornerRadius(12)
                    }
                }

                // Validation Message
                if viewModel.audioFileURL != nil && !viewModel.isVoiceValid {
                    Label("Recording must be at least 5 seconds", systemImage: "info.circle")
                        .font(.caption)
                        .foregroundColor(.orange)
                }
            }
        }
        .padding()
    }

    // MARK: - Submit Button

    private var submitButton: some View {
        HStack {
            Spacer()

            if viewModel.canSubmit {
                Button(action: {
                    Task {
                        await viewModel.submitBrainDump()
                    }
                }) {
                    if viewModel.isProcessing {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            .frame(width: 56, height: 56)
                            .background(Circle().fill(Color.blue))
                    } else {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 56))
                            .foregroundColor(.blue)
                    }
                }
                .disabled(viewModel.isProcessing)
            }

            Spacer()
        }
        .padding(.bottom, 20)
    }
}

// MARK: - Preview

struct BrainDumpView_Previews: PreviewProvider {
    static var previews: some View {
        BrainDumpView(taskService: MockTaskService())
    }
}
