import SwiftUI

struct CarouselToggleBar: View {
    static let buttonSize: CGFloat = 56
    static let verticalPadding: CGFloat = Theme.Spacing.xs
    static let height: CGFloat = buttonSize + (verticalPadding * 2)
    static let bottomPadding: CGFloat = 20
    static let overlayHeight: CGFloat = height + bottomPadding

    let tabs: [HomeTab]
    let selectedTab: HomeTab
    let onTabSelected: (HomeTab) -> Void
    @Namespace private var liquidNamespace

    var body: some View {
        HStack(spacing: 40) {
            ForEach(tabs) { tab in
                Button {
                    if tab != selectedTab {
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                    }
                    withAnimation(Theme.Animation.spring) {
                        onTabSelected(tab)
                    }
                } label: {
                    tabItem(for: tab)
                }
                .buttonStyle(GlassPressableStyle())
                .accessibilityLabel(tab.title)
                .accessibilityHint(tab.accessibilityHint)
            }
        }
        .padding(.horizontal, 30)
        .padding(.vertical, 14)
        .background(
            FloatingGlassBarSurface(cornerRadius: 30, shadowRadius: 20, shadowY: 10)
        )
        .accessibilityElement(children: .contain)
        .animation(Theme.Animation.spring, value: selectedTab)
    }

    @ViewBuilder
    private func tabItem(for tab: HomeTab) -> some View {
        let isActive = tab == selectedTab
        let isCenter = tab == .brainDump
        let capsuleWidth: CGFloat = isCenter ? 80 : 70
        let capsuleHeight: CGFloat = 50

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
                    .blur(radius: 12)
                    .opacity(0.95)
                    .blendMode(.screen)
                    .matchedGeometryEffect(id: "liquidHighlight", in: liquidNamespace)
                    .allowsHitTesting(false)
                    .transition(.opacity)
            }

            Image(systemName: tab.iconName)
                .font(.system(size: isCenter ? 22 : 20, weight: .semibold))
                .foregroundStyle(isActive ? Theme.Colors.accent : Color.gray.opacity(0.6))
                .opacity(isActive ? 1 : 0.7)
                .scaleEffect(isActive ? 1.1 : 1.0)
                .shadow(color: isActive ? Theme.Colors.accent.opacity(0.3) : .clear, radius: 8)
        }
        .frame(width: Self.buttonSize, height: Self.buttonSize)
        .contentShape(Rectangle())
        .transition(.scale.combined(with: .opacity))
    }
}
