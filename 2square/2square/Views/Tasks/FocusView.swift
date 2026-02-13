//
//  FocusView.swift
//  2square
//
//  Redesigned by UX Designer Agent on 31/12/2024.
//

import SwiftUI

enum HomeTab: Int, CaseIterable, Identifiable {
    case focus
    case brainDump
    case prioritize

    var id: Int { rawValue }

    var iconName: String {
        switch self {
        case .focus:
            return "checkmark.circle"
        case .brainDump:
            return "mic.fill"
        case .prioritize:
            return "star"
        }
    }

    var title: String {
        switch self {
        case .focus:
            return "Focus"
        case .brainDump:
            return "Brain Dump"
        case .prioritize:
            return "Prioritize"
        }
    }

    var accessibilityHint: String {
        switch self {
        case .focus:
            return "Swipe left or right or tap to view focus tasks"
        case .brainDump:
            return "Swipe left or right or tap to capture a brain dump"
        case .prioritize:
            return "Swipe left or right or tap to prioritize tasks"
        }
    }

    static var orderedTabs: [HomeTab] { Array(allCases) }

    func next() -> HomeTab {
        let all = HomeTab.orderedTabs
        guard let index = all.firstIndex(of: self) else { return self }
        let nextIndex = all.index(after: index)
        return nextIndex == all.endIndex ? all.first ?? self : all[nextIndex]
    }

    func previous() -> HomeTab {
        let all = HomeTab.orderedTabs
        guard let index = all.firstIndex(of: self) else { return self }
        return index == all.startIndex ? all.last ?? self : all[all.index(before: index)]
    }

    static func loopedTabs(repeatCount: Int = 3) -> [HomeTab] {
        guard repeatCount > 1 else { return orderedTabs }
        return (0..<repeatCount).flatMap { _ in orderedTabs }
    }

    static var loopSeedIndex: Int { orderedTabs.count }
}

struct FocusView: View {
    @StateObject private var viewModel: FocusViewModel
    @StateObject private var prioritizationViewModel: PrioritizationViewModel
    @StateObject private var brainDumpViewModel: BrainDumpViewModel
    @StateObject private var monetizationService: MonetizationService
    @StateObject private var timeTrackingService: TimeTrackingService
    @State private var carouselIndex: Int = HomeTab.loopSeedIndex
    @State private var selectedTab: HomeTab = .focus
    
    // Menu navigation state
    @State private var showSettings = false
    @State private var showNotes = false
    @State private var showStats = false

    private let orderedTabs = HomeTab.orderedTabs
    private let loopedTabs = HomeTab.loopedTabs()
    
    // Store taskService reference for child views
    private let taskService: TaskServiceProtocol

    init(taskService: TaskServiceProtocol, timeTrackingService: TimeTrackingService) {
        self.taskService = taskService
        _viewModel = StateObject(wrappedValue: FocusViewModel(taskService: taskService))
        _timeTrackingService = StateObject(wrappedValue: timeTrackingService)
        
        // Initialize child ViewModels once to persist state between tab switches
        let authService = AuthService(supabase: SupabaseClientProvider.shared.client)
        let monetization = MonetizationService(authService: authService)
        _monetizationService = StateObject(wrappedValue: monetization)
        _prioritizationViewModel = StateObject(wrappedValue: PrioritizationViewModel(taskService: taskService, monetizationService: monetization))
        _brainDumpViewModel = StateObject(wrappedValue: BrainDumpViewModel(taskService: taskService, monetizationService: monetization))
    }

    var body: some View {
        NavigationView {
            ZStack(alignment: .bottom) {
                tabbedContent
                    .background(Theme.Colors.background.ignoresSafeArea())

                CarouselToggleBar(
                    tabs: orderedTabs,
                    selectedTab: selectedTab,
                    onTabSelected: handleTabSelection
                )
                .padding(.horizontal, 20)
                .padding(.bottom, CarouselToggleBar.bottomPadding)
            }
            .navigationBarHidden(selectedTab == .focus)
            .toolbar {
                if selectedTab == .brainDump || selectedTab == .prioritize {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Menu {
                            Button {
                                showSettings = true
                            } label: {
                                Label("Settings", systemImage: "gearshape")
                            }

                            Button {
                                showNotes = true
                            } label: {
                                Label("Notes", systemImage: "doc.text")
                            }

                            Button {
                                showStats = true
                            } label: {
                                Label("Statistics", systemImage: "chart.bar")
                            }
                        } label: {
                            Image(systemName: "line.3.horizontal")
                                .font(.title2)
                                .foregroundColor(Theme.Colors.textPrimary)
                        }
                    }
                }
            }
            .sheet(isPresented: $showSettings) {
                NavigationView {
                    SettingsView()
                }
            }
            .sheet(isPresented: $showNotes) {
                NavigationStack {
                    BrainDumpHistoryListView(taskService: getTaskService())
                }
            }
            .sheet(isPresented: $showStats) {
                NavigationView {
                    StatsView(
                        taskService: getTaskService(),
                        timeTrackingService: timeTrackingService
                    )
                }
            }
            .sheet(isPresented: $timeTrackingService.needsRecovery) {
                if let entry = timeTrackingService.recoveryEntry,
                   let task = viewModel.focusTasks.first(where: { $0.id == entry.taskId }) {
                    TimerRecoveryView(
                        taskTitle: task.title,
                        elapsedTime: entry.duration,
                        onAccept: {
                            timeTrackingService.acceptRecovery()
                        },
                        onReject: {
                            timeTrackingService.rejectRecovery()
                        }
                    )
                    .presentationDetents([.medium])
                    .presentationDragIndicator(.hidden)
                    .interactiveDismissDisabled()
                }
            }
            .refreshable {
                await viewModel.refreshTasks()
            }
            .task {
                await viewModel.refreshState()
            }
            .alert("Only One Task at a Time", isPresented: $viewModel.showAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(viewModel.alertMessage)
            }
        }
    }

    // MARK: - Carousel Content

    private var tabbedContent: some View {
        TabView(selection: $carouselIndex) {
            ForEach(loopedTabs.indices, id: \.self) { index in
                view(for: loopedTabs[index])
                    .tag(index)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .animation(Theme.Animation.spring, value: carouselIndex)
        .onAppear {
            guard loopedTabs.indices.contains(carouselIndex) else { return }
            selectedTab = loopedTabs[carouselIndex]
        }
        .onChange(of: carouselIndex) { _, newValue in
            handleCarouselChange(newValue)
        }
    }

    // MARK: - View Builder

    @ViewBuilder
    private func view(for tab: HomeTab) -> some View {
        switch tab {
        case .focus:
            focusContent
        case .brainDump:
            brainDumpContent
        case .prioritize:
            prioritizeContent
        }
    }

    // MARK: - Focus Content

    private var focusContent: some View {
        ZStack(alignment: .bottom) {
            if !viewModel.hasBatchLoaded {
                loadTasksPrompt
            } else if viewModel.isEmpty {
                emptyState
            } else {
                focusTasksScrollView
            }
            
            // Slide-in banner when all tasks completed
            if viewModel.showLoadBanner {
                LoadTasksBanner(
                    remainingTaskCount: viewModel.remainingTaskCount,
                    onLoadTasks: {
                        Task {
                            await viewModel.loadBatch()
                        }
                    }
                )
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .padding(.bottom, 80) // Above the carousel toggle bar
            }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.8), value: viewModel.showLoadBanner)
    }

    // MARK: - Brain Dump Content

    private var brainDumpContent: some View {
        BrainDumpView(viewModel: brainDumpViewModel, monetizationService: monetizationService, taskService: taskService)
    }

    // MARK: - Prioritize Content

    private var prioritizeContent: some View {
        PrioritizationView(viewModel: prioritizationViewModel, monetizationService: monetizationService, taskService: taskService)
    }

    // MARK: - Focus Tasks ScrollView (Vertically Centered)

    private var focusTasksScrollView: some View {
        GeometryReader { geometry in
            ScrollView(showsIndicators: false) {
                VStack(spacing: Theme.Spacing.md) {
                    // Progress indicator
                    if viewModel.batchTotalCount > 0 {
                        HStack {
                            Text("\(viewModel.completedCount)/\(viewModel.batchTotalCount) completed")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Spacer()
                        }
                        .padding(.horizontal, 4)
                    }
                    
                    ForEach(Array(viewModel.focusTasks.enumerated()), id: \.element.id) { index, task in
                        NavigationLink {
                            TaskDetailView(task: task, taskService: getTaskService())
                                .onDisappear {
                                    Task {
                                        await viewModel.refreshTasks()
                                    }
                                }
                        } label: {
                            FocusTaskCard(
                                task: task,
                                priorityNumber: index + 1,
                                onTriageTap: {
                                    Task {
                                        await viewModel.toggleTaskState(task)
                                    }
                                },
                                timeTrackingService: timeTrackingService
                            )
                        }
                        .buttonStyle(PlainButtonStyle())
                        .contextMenu {
                            Button(role: .destructive) {
                                Task {
                                    await viewModel.deleteTask(task)
                                }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                    
                }
                .padding(.horizontal, Theme.Spacing.md)
                .padding(.vertical, Theme.Spacing.lg)
                .frame(minHeight: geometry.size.height, alignment: .center)
            }
        }
    }

    // MARK: - Load Tasks Prompt (Initial State)
    
    private var loadTasksPrompt: some View {
        VStack(spacing: Theme.Spacing.xl) {
            Spacer()
            
            VStack(spacing: Theme.Spacing.md) {
                Image(systemName: "list.bullet.rectangle.portrait")
                    .font(.system(size: 48))
                    .foregroundColor(.blue.opacity(0.8))
                
                Text("Ready to Focus?")
                    .font(Theme.Typography.title2)
                    .fontWeight(.bold)
                    .foregroundColor(Theme.Colors.textPrimary)
                
                if viewModel.remainingTaskCount > 0 {
                    Text("\(viewModel.remainingTaskCount) task\(viewModel.remainingTaskCount == 1 ? "" : "s") waiting")
                        .font(Theme.Typography.body)
                        .foregroundColor(Theme.Colors.textSecondary)
                } else {
                    Text("Add tasks in Prioritize first")
                        .font(Theme.Typography.body)
                        .foregroundColor(Theme.Colors.textSecondary)
                }
            }
            
            if viewModel.remainingTaskCount > 0 {
                Button {
                    Task {
                        await viewModel.loadBatch()
                    }
                } label: {
                    HStack {
                        Image(systemName: "play.fill")
                        Text("Load Tasks")
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 14)
                    .background(Color.blue)
                    .cornerRadius(25)
                }
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: Theme.Spacing.lg) {
            Spacer()

            // Title
            Text("All Done!")
                .font(Theme.Typography.title2)
                .fontWeight(.semibold)
                .foregroundColor(Theme.Colors.textPrimary)

            // Description
            Text("You've completed all tasks in this batch. Add more in Prioritize.")
                .font(Theme.Typography.body)
                .foregroundColor(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, Theme.Spacing.xxl)

            Spacer()
        }
        .frame(maxWidth: .infinity)
    }

    private func handleCarouselChange(_ index: Int) {
        let count = orderedTabs.count
        guard count > 0 else { return }

        var adjustedIndex = index
        if index < count {
            adjustedIndex += count
        } else if index >= count * 2 {
            adjustedIndex -= count
        }

        if adjustedIndex != index {
            carouselIndex = adjustedIndex
            return
        }

        guard loopedTabs.indices.contains(adjustedIndex) else { return }
        let tab = loopedTabs[adjustedIndex]
        if tab != selectedTab {
            selectedTab = tab
            UISelectionFeedbackGenerator().selectionChanged()
        }

        if tab == .focus {
            Task {
                await viewModel.refreshTasks()
            }
        }
    }

    private func handleTabSelection(_ tab: HomeTab) {
        guard let baseIndex = orderedTabs.firstIndex(of: tab) else { return }
        let count = orderedTabs.count
        let targetIndex = count + baseIndex

        if carouselIndex != targetIndex {
            carouselIndex = targetIndex
        } else {
            handleCarouselChange(targetIndex)
        }
    }

    // Helper to get task service - uses the same instance passed to FocusView
    private func getTaskService() -> TaskServiceProtocol {
        taskService
    }
}

// MARK: - Side Menu View

struct MenuView: View {
    @Environment(\.dismiss) private var dismiss
    let taskService: TaskServiceProtocol
    let timeTrackingService: TimeTrackingService
    let brainDumpViewModel: BrainDumpViewModel
    let monetizationService: MonetizationService

    var body: some View {
        NavigationView {
            List {
                Section {
                    NavigationLink(destination: StatsView(taskService: taskService, timeTrackingService: timeTrackingService)) {
                        Label("Statistics", systemImage: "chart.bar.fill")
                    }

                    NavigationLink(destination: BrainDumpView(viewModel: brainDumpViewModel, monetizationService: monetizationService, taskService: taskService)) {
                        Label("Brain Dump", systemImage: "brain.head.profile")
                    }

                    NavigationLink(destination: TaskListView(taskService: taskService)) {
                        Label("All Tasks", systemImage: "list.bullet")
                    }
                }
            }
            .navigationTitle("Menu")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - Preview

struct FocusView_Previews: PreviewProvider {
    static var previews: some View {
        FocusView(taskService: MockFocusTaskService(), timeTrackingService: TimeTrackingService())
    }
}

// Mock service for previews
class MockFocusTaskService: TaskServiceProtocol {
    func createTask(title: String) async throws {}
    func createTask(title: String, category: String, isFocus: Bool, priorityOrder: Int) async throws -> UUID { UUID() }
    func createTask(title: String, description: String?, category: TaskCategory) async throws -> TodoTask {
        TodoTask(title: title, taskDescription: description, category: category, userId: "preview")
    }
    func fetchTasks() async throws -> [TodoTask] {
        [
            TodoTask(title: "High Priority Task", taskDescription: "Most important task", category: .work, isFocus: true, priorityOrder: 0, userId: "preview"),
            TodoTask(title: "Second Priority", category: .personal, isFocus: true, priorityOrder: 1, userId: "preview"),
            TodoTask(title: "Third Priority", taskDescription: "Still important", category: .health, isFocus: true, priorityOrder: 2, userId: "preview")
        ]
    }
    func fetchQueuedTasks() async throws -> [TodoTask] { [] }
    func updateTask(_ taskId: UUID, title: String, description: String?, category: TaskCategory) async throws -> TodoTask {
        TodoTask(id: taskId, title: title, taskDescription: description, category: category, userId: "preview")
    }
    func updateTaskState(_ taskId: UUID, newState: TodoTaskState) async throws -> TodoTask {
        TodoTask(id: taskId, title: "Sample Task", category: .work, state: newState, userId: "preview")
    }
    func promoteTask(_ taskId: UUID) async throws -> TodoTask {
        TodoTask(id: taskId, title: "Promoted Task", category: .work, userId: "preview")
    }
    func deleteTask(_ taskId: UUID) async throws {}
    func updateFocusTasks(_ taskIds: [UUID]) async throws {}
    func updateTaskPriorities(_ taskIds: [UUID]) async throws {}
}
