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

    @Published var inputMode: InputMode = .voice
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
    private let aiService: AIServiceProtocol
    private let brainDumpAIService: BrainDumpAIServiceProtocol
    private let audioRecorder: AudioRecorder
    private let monetizationService: MonetizationService
    private var cancellables = Set<AnyCancellable>()
    private var draftTimer: Timer?
    private var recordingCheckTimer: Timer?
    
    // MARK: - Extracted Tasks (for review before creating)
    @Published var extractedTasks: [ExtractedTask] = []
    @Published var showTaskReview: Bool = false
    @Published var tasksCreatedSuccessfully: Bool = false

    // MARK: - Note View Navigation
    @Published var showNoteView: Bool = false
    @Published var savedBrainDump: BrainDump? = nil

    // MARK: - Constants

    private let maxTextLength = 5000
    private let minTextLength = 10
    private let minRecordingDuration: TimeInterval = 5.0
    private let draftKey = "brain_dump_draft"
    private let anonymousUserIdKey = "anonymous_user_id"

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

    init(taskService: TaskServiceProtocol, monetizationService: MonetizationService, audioRecorder: AudioRecorder? = nil, aiService: AIServiceProtocol? = nil, brainDumpAIService: BrainDumpAIServiceProtocol? = nil) {
        self.taskService = taskService
        self.monetizationService = monetizationService
        self.audioRecorder = audioRecorder ?? AudioRecorder()
        self.aiService = aiService ?? AIService()
        self.brainDumpAIService = brainDumpAIService ?? BrainDumpAIService()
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
    
    private func getEffectiveUserId() async -> String {
        let authService = AuthService(supabase: SupabaseClientProvider.shared.client)
        
        // Try to get authenticated user first
        if let user = try? await authService.getCurrentUser() {
            return user.id.uuidString
        }
        
        // Fallback: use or create anonymous user ID for offline support
        if let existingId = UserDefaults.standard.string(forKey: anonymousUserIdKey) {
            return existingId
        }
        
        let newId = UUID().uuidString
        UserDefaults.standard.set(newId, forKey: anonymousUserIdKey)
        return newId
    }

    private func submitTextBrainDump() async throws {
        // Save to database (works offline)
        let repository = BrainDumpRepository()
        let userId = await getEffectiveUserId()

        var brainDump = try await repository.saveBrainDump(
            content: textInput,
            inputType: .text,
            duration: nil,
            userId: userId
        )

        print("✅ Text brain dump saved with ID: \(brainDump.id)")

        // Process with AI to extract summary and tasks
        let aiResult = try await brainDumpAIService.processNote(content: textInput)
        brainDump = try await repository.updateAIResults(
            id: brainDump.id,
            summary: aiResult.summary,
            extractedTasks: aiResult.extractedTasks
        )

        // Clear draft after successful save
        clearDraft()

        // Navigate to note view
        savedBrainDump = brainDump
        showNoteView = true
    }

    private func submitVoiceBrainDump() async throws {
        guard let audioURL = audioFileURL else {
            throw BrainDumpError.noAudioFile
        }

        // Save to database
        let repository = BrainDumpRepository()
        let userId = await getEffectiveUserId()

        // TODO: Integrate OpenAI Whisper API for real transcription
        // For now, use placeholder text
        let transcription = "[Voice recording - \(Int(recordingDuration))s] Transcription will be available when Whisper API is integrated."

        var brainDump = try await repository.saveBrainDump(
            content: transcription,
            inputType: .voice,
            duration: recordingDuration,
            userId: userId
        )

        print("✅ Voice brain dump saved with ID: \(brainDump.id), duration: \(recordingDuration)s")

        // Process with AI to extract summary and tasks (from transcription)
        let aiResult = try await brainDumpAIService.processNote(content: transcription)
        brainDump = try await repository.updateAIResults(
            id: brainDump.id,
            summary: aiResult.summary,
            extractedTasks: aiResult.extractedTasks
        )

        // Clear recording after successful submission
        clearRecording()

        // Navigate to note view
        savedBrainDump = brainDump
        showNoteView = true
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
