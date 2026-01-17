//
//  InlineTaskInput.swift
//  2square
//
//  Created by AI Dev Agent on 08/01/2026.
//

import SwiftUI

/// Elegant inline input field for adding tasks
/// Matches app's minimalist design system with subtle styling
struct InlineTaskInput: View {
    @Binding var text: String
    @FocusState private var isFocused: Bool
    var placeholder: String = "Add task..."
    var onSubmit: () -> Void
    var onVoiceInput: (() -> Void)?

    var body: some View {
        HStack(spacing: Theme.Spacing.sm) {
            // Plus icon placeholder
            Image(systemName: "plus")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(Theme.Colors.textSecondary)

            // Text input field
            TextField(placeholder, text: $text)
                .font(Theme.Typography.body)
                .foregroundColor(Theme.Colors.textPrimary)
                .focused($isFocused)
                .submitLabel(.done)
                .onSubmit {
                    if !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        onSubmit()
                    }
                }

            Spacer()

            // Voice input button (optional)
            if let voiceAction = onVoiceInput {
                Button(action: voiceAction) {
                    Image(systemName: "mic.fill")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(isFocused ? Theme.Colors.accent : Theme.Colors.textSecondary)
                }
                .buttonStyle(.plain)
            }

            // Submit button (visible when text is not empty)
            if !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                Button(action: onSubmit) {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 24))
                        .foregroundColor(Theme.Colors.accent)
                }
                .buttonStyle(.plain)
                .transition(.scale.combined(with: .opacity))
            }
        }
        .padding(.horizontal, Theme.Spacing.md)
        .padding(.vertical, Theme.Spacing.sm)
        .background(
            RoundedRectangle(cornerRadius: Theme.CornerRadius.medium)
                .fill(Theme.Colors.backgroundSecondary)
        )
        .overlay(
            RoundedRectangle(cornerRadius: Theme.CornerRadius.medium)
                .strokeBorder(
                    isFocused ? Theme.Colors.accent : Theme.Colors.border,
                    lineWidth: isFocused ? 1.5 : 1
                )
        )
        .animation(Theme.Animation.quick, value: isFocused)
        .animation(Theme.Animation.quick, value: text.isEmpty)
    }
}

// MARK: - Preview

#Preview("Inline Task Input") {
    VStack(spacing: 20) {
        InlineTaskInput(
            text: .constant(""),
            placeholder: "Add task...",
            onSubmit: {},
            onVoiceInput: {}
        )

        InlineTaskInput(
            text: .constant("New task to add"),
            placeholder: "Add task...",
            onSubmit: {},
            onVoiceInput: {}
        )

        InlineTaskInput(
            text: .constant(""),
            placeholder: "Add another task...",
            onSubmit: {}
        )
    }
    .padding()
}
