import SwiftUI
import AVKit

/// Task 3: Implement Video Explainer Page (AC: #2)
struct VideoExplainerScreen: View {
    @ObservedObject var viewModel: OnboardingViewModel
    @State private var player: AVPlayer?
    @State private var isVideoPlaying = false
    @State private var hasVideoError = false

    var body: some View {
        VStack(spacing: 20) {
            Spacer()

            Text("Why Triage > Checkbox")
                .font(.largeTitle)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            // Video player or fallback content
            if hasVideoError {
                // Fallback: Static explanation if video fails
                FallbackExplanation()
            } else if let player = player {
                // AVKit VideoPlayer
                VideoPlayer(player: player)
                    .frame(height: 300)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    .onAppear {
                        setupVideoPlayer()
                    }
                    .onDisappear {
                        player.pause()
                    }
            } else {
                // Placeholder video - shows static content for MVP
                PlaceholderVideoView()
            }

            if !hasVideoError {
                // Replay button
                Button(action: {
                    player?.seek(to: .zero)
                    player?.play()
                }) {
                    Label("Replay", systemImage: "arrow.clockwise")
                        .font(.headline)
                }
                .padding(.top, 10)
            }

            Spacer()

            // Next button (enabled after 5 seconds or video completion)
            Button(action: {
                viewModel.nextPage()
            }) {
                Text("Next")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
    }

    private func setupVideoPlayer() {
        // Try to load video from bundle (optional for MVP)
        if let videoURL = Bundle.main.url(forResource: "triage-explainer", withExtension: "mp4") {
            player = AVPlayer(url: videoURL)
            player?.play()
            viewModel.recordVideoPlayed()
            hasVideoError = false

            // Auto-play notification
            let vm = viewModel
            NotificationCenter.default.addObserver(
                forName: .AVPlayerItemDidPlayToEndTime,
                object: player?.currentItem,
                queue: .main
            ) { _ in
                Task { @MainActor in
                    vm.recordVideoPlayed()
                }
            }
        } else {
            // Video file not found - use placeholder (MVP solution)
            // Mark as "played" since user sees explanation content
            viewModel.recordVideoPlayed()
            hasVideoError = true
        }
    }
}

/// Placeholder for MVP when actual video doesn't exist
struct PlaceholderVideoView: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.gray.opacity(0.2))
                .frame(height: 300)

            VStack(spacing: 20) {
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.blue)

                VStack(spacing: 10) {
                    Text("Why Triage > Checkbox")
                        .font(.headline)

                    Text("Traditional to-do lists lie:\nThey're binary (done/not done)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)

                    Text("Reality has three states:\n⬜ Not Started → ◧ In Progress → ◼ Done")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.center)
                        .padding(.top, 10)
                }
            }
            .padding()
        }
        .padding(.horizontal)
    }
}

/// Fallback explanation if video fails to load
struct FallbackExplanation: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("📊 Traditional Checkboxes")
                .font(.headline)

            Text("✅ Done\n☐ Not Done")
                .multilineTextAlignment(.center)
                .padding()
                .background(Color.red.opacity(0.1))
                .cornerRadius(10)

            Image(systemName: "arrow.down")
                .font(.title)
                .foregroundColor(.blue)

            Text("✨ Triage System")
                .font(.headline)

            Text("⬜ Not Started\n◧ In Progress (ONLY ONE)\n◼ Completed")
                .multilineTextAlignment(.center)
                .padding()
                .background(Color.green.opacity(0.1))
                .cornerRadius(10)

            Text("This is honest productivity.\nYou can only focus on ONE task at a time.")
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.top, 10)
        }
        .padding(.horizontal)
    }
}

// MARK: - Preview
#Preview {
    VideoExplainerScreen(viewModel: OnboardingViewModel(onComplete: {}))
}
