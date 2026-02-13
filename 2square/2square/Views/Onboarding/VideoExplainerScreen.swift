import SwiftUI
import AVKit

/// Task 3: Implement Video Explainer Page (AC: #2)
struct VideoExplainerScreen: View {
    @ObservedObject var viewModel: OnboardingViewModel
    @State private var player: AVPlayer?
    @State private var isVideoPlaying = false
    @State private var hasVideoError = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 20)

            Text("Why Triage > Checkbox")
                .font(.system(.largeTitle, design: .rounded).bold())
                .multilineTextAlignment(.center)
                .foregroundStyle(.white)
                .padding(.horizontal)

            Group {
                if hasVideoError {
                    FallbackExplanation()
                } else if let player = player {
                    VideoPlayer(player: player)
                        .frame(height: 300)
                        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .shadow(color: .black.opacity(0.15), radius: 14, y: 8)
                        .padding(.horizontal)
                        .onAppear { setupVideoPlayer() }
                        .onDisappear { player.pause() }
                } else {
                    PlaceholderVideoView()
                }
            }

            if !hasVideoError {
                Button {
                    player?.seek(to: .zero)
                    player?.play()
                } label: {
                    Label("Replay", systemImage: "arrow.clockwise")
                        .font(.headline.weight(.semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(.ultraThinMaterial)
                        .clipShape(Capsule())
                }
            }

            Spacer()

            Button(action: {
                viewModel.nextPage()
            }) {
                Text("Next")
                    .font(.headline.weight(.semibold))
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(colors: [.blue, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
                    .foregroundStyle(.white)
                    .cornerRadius(14)
                    .shadow(color: .blue.opacity(0.25), radius: 12, y: 6)
            }
            .padding(.horizontal)
            .padding(.bottom, 24)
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
                .fill(.ultraThinMaterial)
                .frame(height: 300)

            VStack(spacing: 20) {
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.white)

                VStack(spacing: 10) {
                    Text("Why Triage > Checkbox")
                        .font(.headline)
                        .foregroundStyle(.white)

                    Text("Traditional to-do lists lie:\nThey're binary (done/not done)")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.8))
                        .multilineTextAlignment(.center)

                    Text("Reality has three states:\n⬜ Not Started → ◧ In Progress → ◼ Done")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white)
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
