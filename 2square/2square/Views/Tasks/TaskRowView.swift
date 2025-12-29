//
//  TaskRowView.swift
//  2square
//
//  Created by AI Dev Agent on 27/12/2025.
//

import SwiftUI

struct TaskRowView: View {
    let task: TodoTask
    var onCheckboxTap: (() -> Void)? = nil

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Triage checkbox
            Button(action: {
                onCheckboxTap?()
            }) {
                Image(systemName: checkboxIcon)
                    .font(.title2)
                    .foregroundColor(checkboxColor)
                    .frame(width: 24, height: 24)
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 4) {
                // Task title
                Text(task.title)
                    .font(.body)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)
                    .lineLimit(2)
                    .strikethrough(task.state == .completed, color: .gray)

                // Task description (if exists)
                if let description = task.taskDescription, !description.isEmpty {
                    Text(description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }

                // Created date
                Text(task.formattedCreatedDate)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            // Category color accent
            RoundedRectangle(cornerRadius: 2)
                .fill(task.category.color)
                .frame(width: 4)
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
        .background(Color(.systemBackground))
        .cornerRadius(8)
    }

    private var checkboxIcon: String {
        switch task.state {
        case .notStarted:
            return "square"
        case .inProgress:
            return "square.inset.filled"
        case .completed:
            return "checkmark.square.fill"
        }
    }

    private var checkboxColor: Color {
        switch task.state {
        case .notStarted:
            return .gray
        case .inProgress:
            return .blue
        case .completed:
            return .green
        }
    }
}

// MARK: - Preview

struct TaskRowView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            TaskRowView  (task: TodoTask.sampleWork)
                .previewLayout(.sizeThatFits)
                .previewDisplayName("Work Task")

            TaskRowView  (task: TodoTask.samplePersonal)
                .previewLayout(.sizeThatFits)
                .previewDisplayName("Personal Task - In Progress")

            TaskRowView  (task: TodoTask.sampleHealth)
                .previewLayout(.sizeThatFits)
                .previewDisplayName("Health Task - Completed")
        }
        .padding()
    }
}
