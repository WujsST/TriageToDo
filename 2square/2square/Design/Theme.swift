//
//  Theme.swift
//  2square
//
//  Created by UX Designer Agent on 31/12/2025.
//  Centralized Design System following minimalist UX principles
//

import SwiftUI

/// Centralized design system for TriageToDo app
/// Follows 8px grid system and minimalist design principles from UX specification
enum Theme {
    // MARK: - Colors

    enum Colors {
        // Primary palette
        static let background = Color(uiColor: UIColor { trait in
            trait.userInterfaceStyle == .dark
                ? UIColor(hex: "#121212")
                : UIColor(hex: "#FFFFFF")
        })
        static let backgroundSecondary = Color(uiColor: UIColor { trait in
            trait.userInterfaceStyle == .dark
                ? UIColor(hex: "#1A1A1A")
                : UIColor(hex: "#F7F7F7")
        })
        static let accent = Color.blue // System blue as per user request

        // Text hierarchy
        static let textPrimary = Color(uiColor: UIColor { trait in
            trait.userInterfaceStyle == .dark
                ? UIColor(hex: "#F2F2F2")
                : UIColor(hex: "#000000")
        })
        static let textSecondary = Color(uiColor: UIColor { trait in
            trait.userInterfaceStyle == .dark
                ? UIColor(hex: "#B5B5B5")
                : UIColor(hex: "#6B6B6B")
        })
        static let textTertiary = Color(white: 0.6)

        // Semantic colors
        static let success = Color.blue
        static let warning = Color.orange
        static let error = Color.red

        // Category colors (vibrant, for visual differentiation)
        static let categoryWork = Color.blue       // Work tasks
        static let categoryPersonal = Color.green  // Personal tasks
        static let categoryHealth = Color.orange   // Health tasks

        // Triage state colors
        static let triageEmpty = Color(white: 0.85)
        static let triageInProgress = accent
        static let triageCompleted = success

        // UI elements
        static let border = Color(uiColor: UIColor { trait in
            trait.userInterfaceStyle == .dark
                ? UIColor.white.withAlphaComponent(0.16)
                : UIColor.black.withAlphaComponent(0.06)
        })
        static let shadow = Color(uiColor: UIColor { trait in
            trait.userInterfaceStyle == .dark
                ? UIColor.black.withAlphaComponent(0.4)
                : UIColor.black.withAlphaComponent(0.04)
        })
    }

    // MARK: - Typography

    enum Typography {
        // Font weights
        enum Weight {
            static let regular = Font.Weight.regular
            static let medium = Font.Weight.medium
            static let semibold = Font.Weight.semibold
            static let bold = Font.Weight.bold
        }

        // Type scale (geometric sans-serif hierarchy)
        static let largeTitle = Font.system(size: 34, weight: .bold, design: .rounded)
        static let title1 = Font.system(size: 28, weight: .bold, design: .rounded)
        static let title2 = Font.system(size: 22, weight: .semibold, design: .rounded)
        static let title3 = Font.system(size: 20, weight: .semibold, design: .rounded)
        static let headline = Font.system(size: 17, weight: .semibold, design: .rounded)
        static let body = Font.system(size: 17, weight: .regular, design: .default)
        static let callout = Font.system(size: 16, weight: .regular, design: .default)
        static let subheadline = Font.system(size: 15, weight: .regular, design: .default)
        static let footnote = Font.system(size: 13, weight: .regular, design: .default)
        static let caption1 = Font.system(size: 12, weight: .regular, design: .default)
        static let caption2 = Font.system(size: 11, weight: .regular, design: .default)
    }

    // MARK: - Spacing (8px grid system)

    enum Spacing {
        static let xxxs: CGFloat = 2   // 2px
        static let xxs: CGFloat = 4    // 4px
        static let xs: CGFloat = 8     // 8px (base unit)
        static let sm: CGFloat = 12    // 12px
        static let md: CGFloat = 16    // 16px
        static let lg: CGFloat = 24    // 24px
        static let xl: CGFloat = 32    // 32px
        static let xxl: CGFloat = 48   // 48px
        static let xxxl: CGFloat = 64  // 64px
    }

    // MARK: - Corner Radius

    enum CornerRadius {
        static let small: CGFloat = 6
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let pill: CGFloat = 100 // For pill-shaped elements
    }

    // MARK: - Animations

    enum Animation {
        /// Spring animation matching existing app patterns
        static let spring = SwiftUI.Animation.spring(response: 0.3, dampingFraction: 0.7)
        /// Smooth ease in/out
        static let easeInOut = SwiftUI.Animation.easeInOut(duration: 0.25)
        /// Quick interaction feedback
        static let quick = SwiftUI.Animation.easeOut(duration: 0.15)
    }

    // MARK: - Shadows

    enum Shadow {
        /// Subtle elevation for cards
        static let card = (color: Colors.shadow, radius: CGFloat(8), x: CGFloat(0), y: CGFloat(2))
    }
}

struct LiquidGlassSurface: View {
    @Environment(\.colorScheme) private var colorScheme
    let cornerRadius: CGFloat
    var includeShadow: Bool = true
    var shadowRadius: CGFloat = 18
    var shadowY: CGFloat = 10

    var body: some View {
        let isDark = colorScheme == .dark
        let tintOpacity = isDark ? 0.12 : 0.08
        let highlightTop = isDark ? 0.18 : 0.22
        let innerStrokeOpacity = isDark ? 0.14 : 0.10
        let shadowOpacity = isDark ? 0.32 : 0.12
        let resolvedShadowRadius = isDark ? shadowRadius + 8 : shadowRadius + 6
        let resolvedShadowY = isDark ? shadowY + 6 : shadowY + 4

        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            .fill(.ultraThinMaterial)
            // White tint to kill gray cast
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(Color.white.opacity(tintOpacity))
            )
            // Top-to-bottom light reflection
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(
                        LinearGradient(
                            stops: [
                                .init(color: Color.white.opacity(highlightTop), location: 0),
                                .init(color: Color.white.opacity(0.04), location: 0.45),
                                .init(color: Color.clear, location: 1.0)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
            )
            // Soft inner top-edge stroke
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(
                        LinearGradient(
                            stops: [
                                .init(color: Color.white.opacity(innerStrokeOpacity), location: 0),
                                .init(color: Color.white.opacity(innerStrokeOpacity * 0.5), location: 0.3),
                                .init(color: Color.clear, location: 0.6)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        ),
                        lineWidth: 0.5
                    )
            )
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .shadow(
                color: Color.black.opacity(shadowOpacity),
                radius: includeShadow ? resolvedShadowRadius : 0,
                x: 0,
                y: includeShadow ? resolvedShadowY : 0
            )
    }
}

struct SystemMenuGlassSurface: View {
    @Environment(\.colorScheme) private var colorScheme
    let cornerRadius: CGFloat
    var includeShadow: Bool = true
    var shadowRadius: CGFloat = 28
    var shadowY: CGFloat = 14

    var body: some View {
        let isDark = colorScheme == .dark
        let tintOpacity = isDark ? 0.16 : 0.12
        let highlightTop = isDark ? 0.32 : 0.28
        let shadowOpacity = isDark ? 0.3 : 0.16

        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            .fill(.ultraThinMaterial)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(Color.white.opacity(tintOpacity))
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(
                        LinearGradient(
                            stops: [
                                .init(color: Color.white.opacity(highlightTop), location: 0),
                                .init(color: Color.white.opacity(0.08), location: 0.4),
                                .init(color: Color.clear, location: 1.0)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(
                        LinearGradient(
                            stops: [
                                .init(color: Color.white.opacity(isDark ? 0.18 : 0.22), location: 0),
                                .init(color: Color.clear, location: 0.18)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        ),
                        lineWidth: 0.4
                    )
            )
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .shadow(
                color: Color.black.opacity(shadowOpacity),
                radius: includeShadow ? 34 : 0,
                x: 0,
                y: includeShadow ? 18 : 0
            )
    }
}

struct FloatingGlassBarSurface: View {
    @Environment(\.colorScheme) private var colorScheme
    let cornerRadius: CGFloat
    var shadowRadius: CGFloat = 20
    var shadowY: CGFloat = 10

    var body: some View {
        let isDark = colorScheme == .dark
        let shadowOpacity = isDark ? 0.24 : 0.08
        let reflectionTop = isDark ? 0.18 : 0.25
        let reflectionMid = isDark ? 0.05 : 0.08
        let strokeOpacity = isDark ? 0.2 : 0.25

        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            .fill(.ultraThinMaterial)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(reflectionTop),
                                Color.white.opacity(reflectionMid),
                                Color.clear
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .blendMode(.overlay)
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Color.white.opacity(strokeOpacity), lineWidth: 1)
                    .blur(radius: 0.5)
            )
            .shadow(color: Color.black.opacity(shadowOpacity), radius: shadowRadius, x: 0, y: shadowY)
    }
}

struct GlassPressableStyle: ButtonStyle {
    var pressedScale: CGFloat = 0.97

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? pressedScale : 1)
            .shadow(
                color: Color.white.opacity(configuration.isPressed ? 0.16 : 0),
                radius: configuration.isPressed ? 12 : 0,
                x: 0,
                y: 0
            )
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

extension UIColor {
    convenience init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            red: CGFloat(r) / 255,
            green: CGFloat(g) / 255,
            blue: CGFloat(b) / 255,
            alpha: CGFloat(a) / 255
        )
    }
}

// MARK: - Color Extension for Hex Support

extension Color {
    /// Initialize Color from hex string
    /// - Parameter hex: Hex color string (e.g., "#00745E" or "00745E")
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
