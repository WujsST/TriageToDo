//
//  TimeAdjustmentView.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import SwiftUI

struct TimeAdjustmentView: View {
    let timeEntry: TimeEntry
    let onSave: (TimeInterval) -> Void
    @Environment(\.dismiss) private var dismiss

    @State private var hours: Int
    @State private var minutes: Int
    @State private var showValidationError = false

    init(timeEntry: TimeEntry, onSave: @escaping (TimeInterval) -> Void) {
        self.timeEntry = timeEntry
        self.onSave = onSave

        let totalMinutes = Int(timeEntry.duration / 60)
        _hours = State(initialValue: totalMinutes / 60)
        _minutes = State(initialValue: totalMinutes % 60)
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                // Current duration
                VStack(spacing: 8) {
                    Text("Current Duration")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Text(timeEntry.formattedDuration)
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                }
                .padding(.top, 20)

                Divider()

                // Adjustment pickers
                VStack(spacing: 16) {
                    Text("Adjust Time")
                        .font(.headline)

                    HStack(spacing: 40) {
                        // Hours picker
                        VStack {
                            Text("Hours")
                                .font(.caption)
                                .foregroundColor(.secondary)

                            Picker("Hours", selection: $hours) {
                                ForEach(0..<24) { hour in
                                    Text("\(hour)").tag(hour)
                                }
                            }
                            .pickerStyle(.wheel)
                            .frame(width: 80, height: 120)
                        }

                        // Minutes picker
                        VStack {
                            Text("Minutes")
                                .font(.caption)
                                .foregroundColor(.secondary)

                            Picker("Minutes", selection: $minutes) {
                                ForEach(0..<60) { minute in
                                    Text("\(minute)").tag(minute)
                                }
                            }
                            .pickerStyle(.wheel)
                            .frame(width: 80, height: 120)
                        }
                    }

                    // New duration preview
                    HStack {
                        Text("New Duration:")
                            .foregroundColor(.secondary)
                        Text(newDurationFormatted)
                            .fontWeight(.semibold)
                    }
                    .font(.subheadline)
                }

                if showValidationError {
                    Text("Duration must be at least 1 minute")
                        .font(.caption)
                        .foregroundColor(.red)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Adjust Time")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveAdjustment()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }

    private var newDuration: TimeInterval {
        TimeInterval(hours * 3600 + minutes * 60)
    }

    private var newDurationFormatted: String {
        if hours > 0 {
            return "\(hours)h \(minutes)m"
        } else {
            return "\(minutes)m"
        }
    }

    private func saveAdjustment() {
        // Validate minimum duration (1 minute)
        guard newDuration >= 60 else {
            showValidationError = true
            return
        }

        onSave(newDuration)
        dismiss()
    }
}

#Preview {
    TimeAdjustmentView(
        timeEntry: TimeEntry(
            taskId: UUID(),
            startTime: Date().addingTimeInterval(-3725),
            endTime: Date()
        ),
        onSave: { _ in }
    )
}
