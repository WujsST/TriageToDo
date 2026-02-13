//
//  AnimatedSaveButton.swift
//  2square
//
//  Created by AI Dev Agent on 17/01/2026.
//

import SwiftUI

struct AnimatedSaveButton: View {
    let isEnabled: Bool
    let isProcessing: Bool
    let isSaved: Bool
    let onSave: () -> Void
    
    var body: some View {
        Button(action: {
            guard isEnabled && !isProcessing else { return }
            onSave()
        }) {
            HStack(spacing: 12) {
                // Animated checkbox
                ZStack {
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(isEnabled ? Theme.Colors.accent : Color.gray, lineWidth: 2)
                        .frame(width: 24, height: 24)
                    
                    if isSaved || isProcessing {
                        if isProcessing {
                            ProgressView()
                                .scaleEffect(0.6)
                                .tint(.white)
                        } else {
                            Image(systemName: "checkmark")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(.white)
                                .transition(.scale.combined(with: .opacity))
                        }
                    }
                }
                .background(
                    RoundedRectangle(cornerRadius: 6)
                        .fill((isSaved || isProcessing) ? Theme.Colors.accent : Color.clear)
                )
                .offset(x: isSaved ? -20 : 0)
                .animation(.spring(response: 0.4, dampingFraction: 0.7), value: isSaved)
                
                // Text label
                Text(isSaved ? "Saved!" : "Save Note")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(isEnabled ? Theme.Colors.textPrimary : Theme.Colors.textSecondary)
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: Theme.CornerRadius.medium)
                    .fill(Color.white)
                    .shadow(color: Theme.Colors.shadow, radius: 8, y: 2)
            )
            .overlay(
                RoundedRectangle(cornerRadius: Theme.CornerRadius.medium)
                    .stroke(Theme.Colors.border, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled || isProcessing)
        .opacity(isEnabled ? 1 : 0.6)
    }
}

#Preview("Enabled") {
    VStack(spacing: 20) {
        AnimatedSaveButton(isEnabled: true, isProcessing: false, isSaved: false) {
            print("Save tapped")
        }
        
        AnimatedSaveButton(isEnabled: false, isProcessing: false, isSaved: false) {
            print("Save tapped")
        }
        
        AnimatedSaveButton(isEnabled: true, isProcessing: true, isSaved: true) {
            print("Save tapped")
        }
    }
    .padding()
    .background(Color.gray.opacity(0.1))
}
