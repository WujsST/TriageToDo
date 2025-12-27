import SwiftUI

/// Task 5: Implement Context-Sensitive Tooltips (AC: #4)
struct TooltipView: View {
    let text: String
    @Binding var isShowing: Bool

    var body: some View {
        if isShowing {
            VStack(spacing: 0) {
                // Pointer arrow
                Triangle()
                    .fill(Color.black.opacity(0.9))
                    .frame(width: 20, height: 10)
                    .offset(y: 1)

                // Tooltip content
                Text(text)
                    .font(.caption)
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color.black.opacity(0.9))
                    .cornerRadius(8)
            }
            .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 2)
            .transition(.scale.combined(with: .opacity))
            .onAppear {
                // Auto-dismiss after 5 seconds
                DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                    withAnimation {
                        isShowing = false
                    }
                }
            }
        }
    }
}

/// Triangle shape for tooltip pointer
struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

// MARK: - Preview
#Preview {
    VStack(spacing: 40) {
        TooltipView(text: "This is a tooltip!", isShowing: .constant(true))

        TooltipView(text: "Sample tooltip text", isShowing: .constant(true))
    }
    .padding()
}
