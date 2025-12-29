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

    init(taskService: TaskServiceProtocol, monetizationService: MonetizationService? = nil) {
        let authService = AuthService(supabase: SupabaseClientProvider.shared.client)
        let monetization = monetizationService ?? MonetizationService(authService: authService)
        _monetizationService = StateObject(wrappedValue: monetization)
        _viewModel = StateObject(wrappedValue: BrainDumpViewModel(taskService: taskService, monetizationService: monetization))
    }

    var body: some View {
        NavigationView {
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
                    Button("Cancel") {
                        dismiss()
                    }
                }

                if viewModel.inputMode == .text && !viewModel.textInput.isEmpty {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Clear") {
                            viewModel.clearDraft()
                        }
                        .foregroundColor(.red)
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
        }
    }

    // MARK: - Mode Picker

    private var modePicker: some View {
        Picker("Input Mode", selection: $viewModel.inputMode) {
            ForEach(InputMode.allCases, id: \.self) { mode in
                HStack {
                    Image(systemName: mode.icon)
                    Text(mode.rawValue)
                }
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
                .padding(.horizontal, 8)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color(uiColor: .systemGray6))
                )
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
        .padding()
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
                VStack(spacing: 12) {
                    Image(systemName: "mic.circle.fill")
                        .font(.system(size: 100))
                        .foregroundColor(.blue)

                    Text("Tap to start recording")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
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
                if viewModel.audioFileURL == nil {
                    // Record Button
                    Button(action: {
                        Task {
                            if viewModel.isRecording {
                                await viewModel.stopRecording()
                            } else {
                                await viewModel.startRecording()
                            }
                        }
                    }) {
                        HStack {
                            Image(systemName: viewModel.isRecording ? "stop.fill" : "mic.fill")
                            Text(viewModel.isRecording ? "Stop Recording" : "Start Recording")
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(viewModel.isRecording ? Color.red : Color.blue)
                        .cornerRadius(12)
                    }
                } else {
                    // Playback and Delete Controls
                    HStack(spacing: 16) {
                        Button(action: {
                            // TODO: Playback functionality - optional enhancement
                        }) {
                            HStack {
                                Image(systemName: "play.fill")
                                Text("Play")
                            }
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.blue)
                            .cornerRadius(12)
                        }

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
        VStack(spacing: 0) {
            Divider()

            Button(action: {
                Task {
                    await viewModel.submitBrainDump()
                }
            }) {
                HStack {
                    if viewModel.isProcessing {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    } else {
                        Image(systemName: "brain.head.profile")
                        Text("Process Brain Dump")
                    }
                }
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(viewModel.canSubmit ? Color.blue : Color.gray)
                .cornerRadius(0)
            }
            .disabled(!viewModel.canSubmit || viewModel.isProcessing)
        }
    }
}

// MARK: - Preview

struct BrainDumpView_Previews: PreviewProvider {
    static var previews: some View {
        BrainDumpView(taskService: MockTaskService())
    }
}
