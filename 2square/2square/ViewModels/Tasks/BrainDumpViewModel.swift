//
//  BrainDumpViewModel.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class BrainDumpViewModel: ObservableObject {
    // MARK: - Published Properties

    @Published var inputMode: InputMode = .text
    @Published var textInput: String = ""
    @Published var isRecording: Bool = false
    @Published var recordingDuration: TimeInterval = 0
    @Published var audioFileURL: URL?
    @Published var isProcessing: Bool = false
    @Published var errorMessage: String?
    @Published var showAlert: Bool = false
    @Published var draftSaved: Bool = false
    @Published var showTimeWarning: Bool = false
    @Published var showUpgradePrompt: Bool = false
    @Published var upgradePromptMessage: String = ""

    // MARK: - Dependencies

    private let taskService: TaskServiceProtocol
    private let audioRecorder: AudioRecorder
    private let monetizationService: MonetizationService
    private var cancellables = Set<AnyCancellable>()
    private var draftTimer: Timer?
    private var recordingCheckTimer: Timer?

    // MARK: - Constants

    private let maxTextLength = 5000
    private let minTextLength = 10
    private let minRecordingDuration: TimeInterval = 5.0
    private let draftKey = "brain_dump_draft"

    // MARK: - Computed Properties

    var characterCount: Int {
        textInput.count
    }

    var isTextValid: Bool {
        textInput.trimmingCharacters(in: .whitespacesAndNewlines).count >= minTextLength
    }

    var isVoiceValid: Bool {
        audioFileURL != nil && recordingDuration >= minRecordingDuration
    }

    var canSubmit: Bool {
        switch inputMode {
        case .text:
            return isTextValid
        case .voice:
            return isVoiceValid
        }
    }

    var characterCountText: String {
        "\(characterCount) / \(maxTextLength)"
    }

    var recordingDurationText: String {
        let minutes = Int(recordingDuration) / 60
        let seconds = Int(recordingDuration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    // MARK: - Initialization

    init(taskService: TaskServiceProtocol, monetizationService: MonetizationService, audioRecorder: AudioRecorder? = nil) {
        self.taskService = taskService
        self.monetizationService = monetizationService
        self.audioRecorder = audioRecorder ?? AudioRecorder()
        loadDraft()
        setupAutosave()
        setupAudioRecorderBindings()
    }

    // MARK: - Public Methods

    func switchMode(_ mode: InputMode) {
        inputMode = mode
    }

    func submitBrainDump() async {
        guard canSubmit else {
            errorMessage = inputMode == .text
                ? "Please enter at least \(minTextLength) characters."
                : "Please record at least \(Int(minRecordingDuration)) seconds of audio."
            showAlert = true
            return
        }

        isProcessing = true
        errorMessage = nil

        do {
            switch inputMode {
            case .text:
                try await submitTextBrainDump()
            case .voice:
                try await submitVoiceBrainDump()
            }
        } catch {
            errorMessage = "Failed to process brain dump: \(error.localizedDescription)"
            showAlert = true
        }

        isProcessing = false
    }

    func clearDraft() {
        textInput = ""
        UserDefaults.standard.removeObject(forKey: draftKey)
        draftSaved = false
    }

    func clearRecording() {
        if let url = audioFileURL {
            try? audioRecorder.deleteRecording(at: url)
        }
        audioFileURL = nil
        recordingDuration = 0
    }

    func startRecording() async {
        // Check quota before starting
        let accessResult = monetizationService.canCreateVoiceDump()
        if !accessResult.isAllowed {
            upgradePromptMessage = accessResult.denialReason ?? "Voice dump limit reached."
            showUpgradePrompt = true
            return
        }

        do {
            let url = try audioRecorder.startRecording()
            // URL will be set via binding from audioRecorder

            // Start checking for time limits
            startRecordingMonitoring()
        } catch {
            errorMessage = "Failed to start recording: \(error.localizedDescription)"
            showAlert = true
        }
    }

    func stopRecording() async {
        stopRecordingMonitoring()

        if let url = audioRecorder.stopRecording() {
            // Track usage
            monetizationService.incrementVoiceDumpCount()
            monetizationService.trackVoiceMinutes(duration: recordingDuration)

            // Encrypt the recording
            do {
                let encryptedURL = try EncryptionHelper.encryptFile(at: url)
                audioFileURL = encryptedURL
            } catch {
                errorMessage = "Failed to encrypt recording: \(error.localizedDescription)"
                showAlert = true
                // Keep unencrypted file if encryption fails
                audioFileURL = url
            }
        }
    }

    func cancelRecording() {
        stopRecordingMonitoring()
        audioRecorder.cancelRecording()
        audioFileURL = nil
        recordingDuration = 0
    }

    // MARK: - Private Methods

    private func submitTextBrainDump() async throws {
        // TODO: Story 4.3 - Send to AI Edge Function for processing
        // For now, just show success message
        print("Submitting text brain dump: \(textInput)")

        // Clear draft after successful submission
        clearDraft()
    }

    private func submitVoiceBrainDump() async throws {
        // TODO: Story 4.2 - Upload audio file
        // TODO: Story 4.3 - Send to AI Edge Function for transcription and processing
        guard let audioURL = audioFileURL else {
            throw BrainDumpError.noAudioFile
        }

        print("Submitting voice brain dump from: \(audioURL.path)")

        // Clear recording after successful submission
        clearRecording()
    }

    private func loadDraft() {
        if let draft = UserDefaults.standard.string(forKey: draftKey) {
            textInput = draft
        }
    }

    private func setupAutosave() {
        // Auto-save text input every 30 seconds
        draftTimer = Timer.scheduledTimer(withTimeInterval: 30.0, repeats: true) { [weak self] _ in
            self?.saveDraft()
        }
    }

    private func setupAudioRecorderBindings() {
        // Bind recording state from AudioRecorder
        audioRecorder.$isRecording
            .assign(to: &$isRecording)

        // Bind recording duration from AudioRecorder
        audioRecorder.$recordingDuration
            .assign(to: &$recordingDuration)
    }

    private func saveDraft() {
        guard !textInput.isEmpty else { return }
        UserDefaults.standard.set(textInput, forKey: draftKey)
        draftSaved = true

        // Hide "Draft saved" indicator after 2 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            self.draftSaved = false
        }
    }

    private func startRecordingMonitoring() {
        // FIX: Invalidate existing timer to prevent memory leak
        recordingCheckTimer?.invalidate()
        recordingCheckTimer = nil
        showTimeWarning = false

        // Check every second for time limits
        recordingCheckTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }

            // Check for 80% warning
            if self.monetizationService.shouldWarnAboutTimeLimit(currentDuration: self.recordingDuration) && !self.showTimeWarning {
                self.showTimeWarning = true
            }

            // Check for exceeded limit - auto-stop
            // FIX: Guard against race condition - only stop if still recording
            if self.monetizationService.hasExceededTimeLimit(currentDuration: self.recordingDuration) {
                guard self.isRecording else { return }
                Task {
                    await self.stopRecording()
                }
            }
        }
    }

    private func stopRecordingMonitoring() {
        recordingCheckTimer?.invalidate()
        recordingCheckTimer = nil
        showTimeWarning = false
    }

    deinit {
        draftTimer?.invalidate()
        recordingCheckTimer?.invalidate()
    }
}

// MARK: - Errors

enum BrainDumpError: LocalizedError {
    case noAudioFile
    case textTooShort
    case recordingTooShort

    var errorDescription: String? {
        switch self {
        case .noAudioFile:
            return "No audio recording found."
        case .textTooShort:
            return "Text input is too short."
        case .recordingTooShort:
            return "Recording is too short."
        }
    }
}
