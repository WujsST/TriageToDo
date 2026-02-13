//
//  AudioRecorder.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import Foundation
import AVFoundation
import Combine
import CoreGraphics

@MainActor
class AudioRecorder: NSObject, ObservableObject {
    // MARK: - Published Properties

    @Published var isRecording: Bool = false
    @Published var recordingDuration: TimeInterval = 0
    @Published var audioLevel: CGFloat = 0
    @Published var errorMessage: String?

    // MARK: - Private Properties

    private var audioRecorder: AVAudioRecorder?
    private var recordingTimer: Timer?
    private var recordingStartTime: Date?
    private var currentRecordingURL: URL?

    // MARK: - Constants

    private let recordingsDirectory = "BrainDumps"

    // MARK: - Audio Settings

    private let audioSettings: [String: Any] = [
        AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
        AVSampleRateKey: 44100,
        AVNumberOfChannelsKey: 1,
        AVEncoderAudioQualityKey: AVAudioQuality.medium.rawValue
    ]

    // MARK: - Initialization

    override init() {
        super.init()
        setupRecordingsDirectory()
    }

    // MARK: - Public Methods

    func startRecording() async throws -> URL {
        // Check if already recording
        guard !isRecording else {
            throw AudioRecorderError.alreadyRecording
        }

        // Check microphone permission
        let permission = AVAudioSession.sharedInstance().recordPermission
        switch permission {
        case .granted:
            break
        case .denied:
            throw AudioRecorderError.permissionDenied
        case .undetermined:
            let granted = await requestMicrophonePermission()
            guard granted else {
                throw AudioRecorderError.permissionDenied
            }
        @unknown default:
            throw AudioRecorderError.permissionDenied
        }

        // Configure audio session
        try configureAudioSession()

        // Generate unique filename
        let filename = "\(UUID().uuidString).m4a"
        let fileURL = try getRecordingsDirectory().appendingPathComponent(filename)

        // Create and configure audio recorder
        audioRecorder = try AVAudioRecorder(url: fileURL, settings: audioSettings)
        audioRecorder?.delegate = self
        audioRecorder?.prepareToRecord()
        audioRecorder?.isMeteringEnabled = true

        // Start recording
        guard audioRecorder?.record() == true else {
            throw AudioRecorderError.failedToStart
        }

        // Update state
        isRecording = true
        recordingStartTime = Date()
        recordingDuration = 0
        audioLevel = 0
        currentRecordingURL = fileURL

        // Start timer
        startTimer()

        return fileURL
    }

    func stopRecording() -> URL? {
        guard isRecording else { return nil }

        // Stop recording
        audioRecorder?.stop()

        // Stop timer
        stopTimer()

        // Update state
        isRecording = false
        audioLevel = 0
        let url = currentRecordingURL

        // Cleanup
        audioRecorder = nil
        recordingStartTime = nil
        currentRecordingURL = nil

        return url
    }

    func cancelRecording() {
        guard isRecording else { return }

        // Stop recording
        audioRecorder?.stop()
        audioRecorder?.deleteRecording()

        // Stop timer
        stopTimer()

        // Update state
        isRecording = false
        audioLevel = 0

        // Cleanup
        audioRecorder = nil
        recordingStartTime = nil

        // Delete file if exists
        if let url = currentRecordingURL {
            try? FileManager.default.removeItem(at: url)
        }
        currentRecordingURL = nil
    }

    func deleteRecording(at url: URL) throws {
        try FileManager.default.removeItem(at: url)
    }

    // MARK: - Private Methods

    private func configureAudioSession() throws {
        let session = AVAudioSession.sharedInstance()

        try session.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker])
        try session.setActive(true)
    }

    private func requestMicrophonePermission() async -> Bool {
        await withCheckedContinuation { continuation in
            AVAudioSession.sharedInstance().requestRecordPermission { granted in
                continuation.resume(returning: granted)
            }
        }
    }

    private func setupRecordingsDirectory() {
        do {
            let directory = try getRecordingsDirectory()
            if !FileManager.default.fileExists(atPath: directory.path) {
                try FileManager.default.createDirectory(
                    at: directory,
                    withIntermediateDirectories: true,
                    attributes: [FileAttributeKey.protectionKey: FileProtectionType.completeUntilFirstUserAuthentication]
                )
            }
        } catch {
            print("Failed to create recordings directory: \(error)")
        }
    }

    private func getRecordingsDirectory() throws -> URL {
        let documentsDirectory = try FileManager.default.url(
            for: .documentDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true
        )
        return documentsDirectory.appendingPathComponent(recordingsDirectory)
    }

    private func startTimer() {
        recordingTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self = self, let startTime = self.recordingStartTime else { return }
            self.recordingDuration = Date().timeIntervalSince(startTime)
            if let recorder = self.audioRecorder {
                recorder.updateMeters()
                let power = recorder.averagePower(forChannel: 0)
                let normalized = max(0, min(1, (power + 50) / 50))
                self.audioLevel = (self.audioLevel * 0.75) + (CGFloat(normalized) * 0.25)
            }
        }
    }

    private func stopTimer() {
        recordingTimer?.invalidate()
        recordingTimer = nil
        audioLevel = 0
    }
}

// MARK: - AVAudioRecorderDelegate

extension AudioRecorder: AVAudioRecorderDelegate {
    nonisolated func audioRecorderDidFinishRecording(_ recorder: AVAudioRecorder, successfully flag: Bool) {
        Task { @MainActor in
            if !flag {
                errorMessage = "Recording failed to complete successfully"
            }
        }
    }

    nonisolated func audioRecorderEncodeErrorDidOccur(_ recorder: AVAudioRecorder, error: Error?) {
        Task { @MainActor in
            errorMessage = error?.localizedDescription ?? "An encoding error occurred"
            isRecording = false
            stopTimer()
        }
    }
}

// MARK: - Errors

enum AudioRecorderError: LocalizedError {
    case alreadyRecording
    case failedToStart
    case permissionDenied
    case storageError

    var errorDescription: String? {
        switch self {
        case .alreadyRecording:
            return "Already recording"
        case .failedToStart:
            return "Failed to start recording"
        case .permissionDenied:
            return "Microphone permission denied"
        case .storageError:
            return "Failed to save recording"
        }
    }
}
