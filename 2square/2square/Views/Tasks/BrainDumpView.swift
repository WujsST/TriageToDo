//
//  BrainDumpView.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import SwiftUI

struct BrainDumpView: View {
    @ObservedObject var viewModel: BrainDumpViewModel
    @ObservedObject var monetizationService: MonetizationService
    @Environment(\.dismiss) private var dismiss

    @State private var isSaveButtonSaved = false

    private let taskService: TaskServiceProtocol

    init(viewModel: BrainDumpViewModel, monetizationService: MonetizationService, taskService: TaskServiceProtocol) {
        self.viewModel = viewModel
        self.monetizationService = monetizationService
        self.taskService = taskService
    }

    var body: some View {
        ZStack(alignment: .top) {
            // Content Area with vertical swipe
            Group {
                if viewModel.inputMode == .voice {
                    voiceInputView
                } else {
                    textInputView
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .contentShape(Rectangle())
            .simultaneousGesture(
                DragGesture(minimumDistance: 30)
                    .onEnded { value in
                        let verticalMovement = abs(value.translation.height)
                        let horizontalMovement = abs(value.translation.width)
                        
                        // Only handle vertical swipes (vertical > horizontal)
                        if verticalMovement > horizontalMovement && verticalMovement > 30 {
                            withAnimation(Theme.Animation.spring) {
                                // Toggle mode - any vertical swipe switches
                                viewModel.inputMode = viewModel.inputMode == .voice ? .text : .voice
                            }
                            UIImpactFeedbackGenerator(style: .light).impactOccurred()
                        }
                    }
            )

            // Draft saved toast
            let showToast = viewModel.draftSaved
            HStack(spacing: 8) {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
                Text("Draft saved")
                    .font(.caption)
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(
                Capsule()
                    .fill(Color.black.opacity(0.85))
            )
            .padding(.top, 12)
            .opacity(showToast ? 1 : 0)
            .offset(y: showToast ? 0 : -20)
            .animation(.easeInOut(duration: 0.25), value: showToast)
        }
        // Vertical toggle bar on the right
        .overlay(alignment: .trailing) {
            InputModeToggleBar(selectedMode: $viewModel.inputMode)
                .padding(.trailing, 16)
        }
        .navigationTitle("Brain Dump")
        .navigationBarTitleDisplayMode(.inline)
        .onChange(of: viewModel.textInput) { _, newValue in
            if newValue.isEmpty {
                withAnimation(.easeInOut(duration: 0.25)) {
                    isSaveButtonSaved = false
                }
            }
        }
        .onChange(of: viewModel.audioFileURL) { _, newValue in
            if newValue == nil {
                withAnimation(.easeInOut(duration: 0.25)) {
                    isSaveButtonSaved = false
                }
            }
        }
        .onChange(of: viewModel.inputMode) { _, _ in
            withAnimation(.easeInOut(duration: 0.25)) {
                isSaveButtonSaved = false
            }
        }
        // Save button floating above bottom bar
        .overlay(alignment: .bottom) {
            submitButton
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
    }

    // MARK: - Text Input View

    private var textInputView: some View {
        VStack(alignment: .leading, spacing: 16) {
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
        ZStack {
            if viewModel.isRecording {
                recordingWaveformView
                    .transition(.opacity.combined(with: .scale(scale: 0.95)))
            } else if viewModel.audioFileURL != nil {
                savingStateView
                    .transition(.opacity)
            } else {
                idleMicButton
                    .transition(.opacity.combined(with: .scale(scale: 0.9)))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .animation(.spring(response: 0.4, dampingFraction: 0.8), value: viewModel.isRecording)
        .animation(.easeInOut(duration: 0.25), value: viewModel.audioFileURL != nil)
    }

    private var idleMicButton: some View {
        VStack(spacing: 16) {
            Spacer()

            Button(action: {
                Task {
                    await viewModel.startRecording()
                }
            }) {
                ZStack {
                    LiquidGlassSurface(cornerRadius: 44, includeShadow: true)
                    Image(systemName: "mic.fill")
                        .font(.system(size: 36, weight: .medium))
                        .foregroundColor(.blue)
                }
                .frame(width: 88, height: 88)
            }
            .buttonStyle(.plain)

            Text("Tap to record")
                .font(.subheadline)
                .foregroundColor(Theme.Colors.textSecondary)

            Spacer()
        }
    }

    private var recordingWaveformView: some View {
        VStack(spacing: 0) {
            Spacer()

            // Timer
            Text(viewModel.recordingDurationText)
                .font(.system(size: 48, weight: .light, design: .monospaced))
                .foregroundColor(Theme.Colors.textSecondary)
                .padding(.bottom, 32)

            // Full-width waveform
            SiriWaveformView(audioLevel: viewModel.audioLevel, isActive: viewModel.isRecording)
                .frame(height: 120)

            Spacer()

            // Stop button
            Button(action: {
                Task {
                    await viewModel.stopRecording()
                }
            }) {
                ZStack {
                    LiquidGlassSurface(cornerRadius: 36, includeShadow: true)
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.blue)
                        .frame(width: 24, height: 24)
                }
                .frame(width: 72, height: 72)
            }
            .buttonStyle(.plain)
            .padding(.bottom, 140)
        }
    }

    private var savingStateView: some View {
        VStack(spacing: 16) {
            Spacer()

            Button(action: {
                viewModel.clearRecording()
            }) {
                ZStack {
                    LiquidGlassSurface(cornerRadius: 40, includeShadow: true)
                    Image(systemName: "trash.fill")
                        .font(.system(size: 28))
                        .foregroundColor(Theme.Colors.textSecondary)
                }
                .frame(width: 80, height: 80)
            }
            .buttonStyle(.plain)

            Text("Saving...")
                .font(.subheadline)
                .foregroundColor(Theme.Colors.textSecondary)

            Spacer()

            // Validation Message
            if !viewModel.isVoiceValid {
                Label("Recording must be at least 5 seconds", systemImage: "info.circle")
                    .font(.caption)
                    .foregroundColor(.orange)
                    .padding(.bottom, 20)
            }
        }
    }

    // MARK: - Submit Button

    private var submitButton: some View {
        // Only show save button for text mode (voice mode auto-saves)
        let showButton = viewModel.inputMode == .text && !viewModel.textInput.isEmpty

        return AnimatedSaveButton(
            isEnabled: viewModel.canSubmit,
            isProcessing: viewModel.isProcessing,
            isSaved: isSaveButtonSaved
        ) {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                isSaveButtonSaved = true
            }

            Task {
                await viewModel.submitBrainDump()
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                withAnimation(.easeInOut(duration: 0.25)) {
                    isSaveButtonSaved = false
                }
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 12)
        .padding(.bottom, 120) // higher above bottom bar
        .opacity(showButton ? 1 : 0)
        .offset(y: showButton ? 0 : 30)
        .shadow(color: Color.black.opacity(0.15), radius: 10, y: 4)
        .animation(.easeInOut(duration: 0.25), value: showButton)
        .allowsHitTesting(showButton)
        .accessibilityHidden(!showButton)
    }
}

// MARK: - Preview

struct BrainDumpView_Previews: PreviewProvider {
    static var previews: some View {
        let authService = AuthService(supabase: SupabaseClientProvider.shared.client)
        let monetizationService = MonetizationService(authService: authService)
        let taskService = MockTaskService()
        let viewModel = BrainDumpViewModel(taskService: taskService, monetizationService: monetizationService)
        
        BrainDumpView(viewModel: viewModel, monetizationService: monetizationService, taskService: taskService)
    }
}
