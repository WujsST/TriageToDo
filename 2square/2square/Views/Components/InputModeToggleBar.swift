import SwiftUI

struct InputModeToggleBar: View {
    @Binding var selectedMode: InputMode
    @Namespace private var liquidNamespace

    var body: some View {
        VStack(spacing: Theme.Spacing.xs) {
            ForEach(InputMode.allCases, id: \.self) { mode in
                Button {
                    if mode != selectedMode {
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                        withAnimation(Theme.Animation.spring) { selectedMode = mode }
                    }
                } label: {
                    modeItem(for: mode)
                }
                .buttonStyle(GlassPressableStyle())
                .accessibilityLabel(mode.rawValue)
                .accessibilityHint("Switch to \(mode.rawValue) input mode")
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(
            FloatingGlassBarSurface(cornerRadius: Theme.CornerRadius.pill, shadowRadius: 20, shadowY: 10)
        )
        .accessibilityElement(children: .contain)
        .animation(Theme.Animation.spring, value: selectedMode)
    }

    @ViewBuilder
    private func modeItem(for mode: InputMode) -> some View {
        let isActive = mode == selectedMode
        let capsuleWidth: CGFloat = 62
        let capsuleHeight: CGFloat = 46

        ZStack {
            if isActive {
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(0.9),
                                Theme.Colors.accent.opacity(0.35),
                                Theme.Colors.accent.opacity(0.18),
                                Color.clear
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay(
                        Capsule()
                            .fill(Theme.Colors.accent.opacity(0.2))
                            .blur(radius: 10)
                    )
                    .frame(width: capsuleWidth, height: capsuleHeight)
                    .scaleEffect(x: isActive ? 1.05 : 0.95, y: isActive ? 1.02 : 0.98)
                    .blur(radius: 11)
                    .opacity(0.95)
                    .blendMode(.screen)
                    .matchedGeometryEffect(id: "liquidHighlight", in: liquidNamespace)
                    .allowsHitTesting(false)
                    .transition(.opacity)
            }

            Image(systemName: mode.icon)
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(isActive ? Theme.Colors.accent : Color.gray.opacity(0.6))
                .opacity(isActive ? 1 : 0.7)
                .scaleEffect(isActive ? 1.1 : 1.0)
                .shadow(color: isActive ? Theme.Colors.accent.opacity(0.3) : .clear, radius: 8)
        }
        .frame(width: 48, height: 48)
        .contentShape(Rectangle())
        .transition(.scale.combined(with: .opacity))
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.3).ignoresSafeArea()
        InputModeToggleBar(selectedMode: .constant(.voice))
    }
}
