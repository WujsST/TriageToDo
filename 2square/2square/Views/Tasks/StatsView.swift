//
//  StatsView.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import SwiftUI

struct StatsView: View {
    @StateObject private var viewModel: StatsViewModel
    @State private var showingExportSheet = false

    init(taskService: TaskServiceProtocol, timeTrackingService: TimeTrackingService) {
        _viewModel = StateObject(wrappedValue: StatsViewModel(
            taskService: taskService,
            timeTrackingService: timeTrackingService
        ))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                VStack(spacing: 8) {
                    Text("Weekly Summary")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text(viewModel.weekDateRange)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.top)

                // Main Stats Cards
                VStack(spacing: 16) {
                    StatCardView(
                        icon: "checkmark.circle.fill",
                        title: "Tasks Completed",
                        value: "\(viewModel.tasksCompletedThisWeek)",
                        color: .green
                    )

                    StatCardView(
                        icon: "clock.fill",
                        title: "Hours Tracked",
                        value: viewModel.hoursTrackedFormatted,
                        color: .blue
                    )

                    StatCardView(
                        icon: "flame.fill",
                        title: "Current Streak",
                        value: "\(viewModel.currentStreak) days",
                        color: .orange
                    )
                }
                .padding(.horizontal)

                // Overdue Tasks Section
                if !viewModel.overdueTasks.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.red)
                            Text("Overdue Tasks")
                                .font(.headline)
                            Spacer()
                            Text("\(viewModel.overdueTasks.count)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }

                        ForEach(viewModel.overdueTasks) { task in
                            HStack {
                                Circle()
                                    .fill(Color.red.opacity(0.2))
                                    .frame(width: 8, height: 8)

                                Text(task.title)
                                    .font(.subheadline)
                                    .lineLimit(2)

                                Spacer()

                                Text(task.formattedCreatedDate)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    .padding()
                    .background(Color.red.opacity(0.05))
                    .cornerRadius(12)
                    .padding(.horizontal)
                }

                // Export Button
                Button(action: {
                    showingExportSheet = true
                }) {
                    HStack {
                        Image(systemName: "square.and.arrow.up")
                        Text("Export Summary")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
        }
        .navigationTitle("Stats")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadStats()
        }
        .refreshable {
            await viewModel.loadStats()
        }
        .sheet(isPresented: $showingExportSheet) {
            ShareSheet(activityItems: [viewModel.exportText])
        }
    }
}

// MARK: - Stat Card View

struct StatCardView: View {
    let icon: String
    let title: String
    let value: String
    let color: Color

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 40))
                .foregroundColor(color)
                .frame(width: 60, height: 60)
                .background(color.opacity(0.1))
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Text(value)
                    .font(.title2)
                    .fontWeight(.bold)
            }

            Spacer()
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

// MARK: - Share Sheet

struct ShareSheet: UIViewControllerRepresentable {
    let activityItems: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: activityItems, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

// MARK: - Preview

#Preview {
    NavigationView {
        StatsView(
            taskService: MockTaskService(),
            timeTrackingService: TimeTrackingService()
        )
    }
}
