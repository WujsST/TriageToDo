import SwiftUI

struct SiriWaveformView: View {
    var audioLevel: CGFloat
    var isActive: Bool

    private let waveCount = 3
    private let baseAmplitude: CGFloat = 8
    private let maxAmplitude: CGFloat = 40

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 60.0)) { timeline in
            let time = timeline.date.timeIntervalSinceReferenceDate

            Canvas { context, size in
                let midY = size.height / 2
                let width = size.width

                for waveIndex in 0..<waveCount {
                    let config = waveConfig(for: waveIndex)
                    let path = wavePath(
                        width: width,
                        midY: midY,
                        time: time,
                        frequency: config.frequency,
                        phase: config.phase,
                        amplitudeMultiplier: config.amplitudeMultiplier
                    )
                    context.fill(path, with: .color(config.color))
                }
            }
        }
    }

    private struct WaveConfig {
        let frequency: Double
        let phase: Double
        let amplitudeMultiplier: CGFloat
        let color: Color
    }

    private func waveConfig(for index: Int) -> WaveConfig {
        switch index {
        case 0:
            return WaveConfig(
                frequency: 1.2,
                phase: 0,
                amplitudeMultiplier: 1.0,
                color: Color.blue.opacity(0.12)
            )
        case 1:
            return WaveConfig(
                frequency: 1.5,
                phase: 0.4,
                amplitudeMultiplier: 0.8,
                color: Color.blue.opacity(0.22)
            )
        default:
            return WaveConfig(
                frequency: 1.8,
                phase: 0.8,
                amplitudeMultiplier: 0.6,
                color: Color.blue.opacity(0.35)
            )
        }
    }

    private func wavePath(
        width: CGFloat,
        midY: CGFloat,
        time: TimeInterval,
        frequency: Double,
        phase: Double,
        amplitudeMultiplier: CGFloat
    ) -> Path {
        let normalizedLevel = max(0.08, min(1, audioLevel))
        let dynamicAmplitude = isActive
            ? baseAmplitude + (maxAmplitude - baseAmplitude) * normalizedLevel * amplitudeMultiplier
            : baseAmplitude * 0.5 * amplitudeMultiplier

        let animationSpeed: Double = isActive ? 2.5 : 1.2
        let timePhase = time * animationSpeed + phase

        var path = Path()
        path.move(to: CGPoint(x: 0, y: midY))

        let step: CGFloat = 2
        for x in stride(from: 0, through: width, by: step) {
            let relativeX = x / width
            let sineValue = sin(relativeX * .pi * 2 * frequency + timePhase)
            let envelope = sin(relativeX * .pi)
            let y = midY + sineValue * dynamicAmplitude * envelope
            path.addLine(to: CGPoint(x: x, y: y))
        }

        path.addLine(to: CGPoint(x: width, y: midY + dynamicAmplitude))
        path.addLine(to: CGPoint(x: width, y: midY + dynamicAmplitude + 2))

        for x in stride(from: width, through: 0, by: -step) {
            let relativeX = x / width
            let sineValue = sin(relativeX * .pi * 2 * frequency + timePhase)
            let envelope = sin(relativeX * .pi)
            let y = midY + sineValue * dynamicAmplitude * envelope + 2
            path.addLine(to: CGPoint(x: x, y: y))
        }

        path.closeSubpath()
        return path
    }
}

#Preview {
    VStack(spacing: 40) {
        Text("Idle")
            .font(.caption)
        SiriWaveformView(audioLevel: 0.1, isActive: false)
            .frame(height: 100)

        Text("Active - Low")
            .font(.caption)
        SiriWaveformView(audioLevel: 0.3, isActive: true)
            .frame(height: 100)

        Text("Active - High")
            .font(.caption)
        SiriWaveformView(audioLevel: 0.9, isActive: true)
            .frame(height: 100)
    }
    .padding()
}
