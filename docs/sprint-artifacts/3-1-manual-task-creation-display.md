# Story 3.1: Manual Task Creation & Display

Status: ready-for-dev

## Story

As a user,
I want to create tasks manually and see them in a list,
so that I can manage my to-dos.

## Acceptance Criteria

1. **Given** I am on the main task screen, **when** I tap a "New Task" button, **then** a view appears allowing me to enter a task title and select a preset category (Work, Personal, Health).
2. **Given** I enter task details, **when** I tap "Save", **then** the new task is persisted to Core Data and appears in the `TaskListView`, grouped by its category.
3. **Given** tasks exist, **when** I view the task list, **then** tasks are displayed grouped by category with clear visual separation.
4. **Given** the task list, **when** it loads, **then** the view is managed by a `TaskListViewModel` that fetches tasks from the repository.

## Tasks / Subtasks

- [ ] **Task 1: Create TaskListView UI** (AC: #1, #3)
    - [ ] Create `TaskListView.swift` in `Views/Tasks/` directory
    - [ ] Design list UI with:
        - Navigation title: "Tasks"
        - Floating "+" button for creating new task
        - Grouped list by category (Work, Personal, Health)
        - Category headers with icons and count
        - Empty state when no tasks exist
    - [ ] Use `List` with `Section` for category grouping
    - [ ] Add pull-to-refresh functionality
    - [ ] Implement swipe actions placeholder (delete in Story 3.2)

- [ ] **Task 2: Create CreateTaskView UI** (AC: #1)
    - [ ] Create `CreateTaskView.swift` in `Views/Tasks/` directory
    - [ ] Present as modal sheet when "+" button tapped
    - [ ] Add form fields:
        - Task title TextField (required)
        - Task description TextField (optional, multiline)
        - Category picker (Work, Personal, Health)
    - [ ] Add action buttons:
        - "Cancel" - dismiss sheet
        - "Save" - create task and dismiss
    - [ ] Add validation: title required (min 3 characters)
    - [ ] Auto-focus title field when view appears
    - [ ] Dismiss keyboard on background tap

- [ ] **Task 3: Create TaskListViewModel** (AC: #2, #4)
    - [ ] Create `TaskListViewModel.swift` in `ViewModels/Tasks/` directory
    - [ ] Inject `TaskServiceProtocol` via initializer
    - [ ] Add `@Published` properties:
        - `var tasks: [Task] = []`
        - `var groupedTasks: [TaskCategory: [Task]] = [:]`
        - `var isLoading: Bool = false`
        - `var errorMessage: String?`
    - [ ] Implement methods:
        - `func fetchTasks() async`
        - `func refreshTasks() async`
        - `func groupTasksByCategory()`
    - [ ] Subscribe to task changes (Core Data or service notifications)
    - [ ] Handle loading and error states

- [ ] **Task 4: Create CreateTaskViewModel** (AC: #1, #2)
    - [ ] Create `CreateTaskViewModel.swift` in `ViewModels/Tasks/` directory
    - [ ] Inject `TaskServiceProtocol` via initializer
    - [ ] Add `@Published` properties:
        - `var title: String = ""`
        - `var taskDescription: String = ""`
        - `var selectedCategory: TaskCategory = .work`
        - `var isLoading: Bool = false`
        - `var errorMessage: String?`
    - [ ] Implement methods:
        - `func createTask() async throws`
        - `func validateInput() -> Bool`
    - [ ] Add validation logic (title not empty, min 3 chars)
    - [ ] Call `TaskService.createTask()` with user ID from AuthService

- [ ] **Task 5: Implement TaskService.createTask()** (AC: #2)
    - [ ] Update `TaskService.swift` in `Services/` directory
    - [ ] Add method: `func createTask(title: String, description: String?, category: TaskCategory) async throws -> Task`
    - [ ] Get current user ID from `AuthService`
    - [ ] Call `TaskRepository.createTask()` with all parameters
    - [ ] Map Core Data entity to Task model
    - [ ] Return created task
    - [ ] Handle errors (auth, validation, persistence)

- [ ] **Task 6: Create Task Model** (AC: #2, #3)
    - [ ] Create `Task.swift` in `Models/` directory
    - [ ] Define struct with properties matching TaskEntity:
        - `id: UUID`
        - `title: String`
        - `taskDescription: String?`
        - `category: TaskCategory`
        - `state: TaskState`
        - `isFocus: Bool`
        - `priorityOrder: Int`
        - `isQueued: Bool`
        - `createdAt: Date`
        - `userId: String`
    - [ ] Add `TaskState` enum: `.notStarted`, `.inProgress`, `.completed`
    - [ ] Add computed properties for display (formatted dates, etc.)
    - [ ] Conform to `Identifiable`, `Equatable`

- [ ] **Task 7: Create TaskRowView Component** (AC: #3)
    - [ ] Create `TaskRowView.swift` in `Views/Components/` directory
    - [ ] Display task information:
        - Triage checkbox (placeholder - implemented in 3.3)
        - Task title
        - Task description (if exists)
        - Created date
    - [ ] Add visual styling:
        - Category color accent
        - Font hierarchy (title bold, description secondary)
        - Spacing and padding
    - [ ] Support dark mode
    - [ ] Add tap gesture (navigate to detail - Story 3.2)

- [ ] **Task 8: Implement Category Grouping Logic** (AC: #3)
    - [ ] In `TaskListViewModel.groupTasksByCategory()`:
        - Sort tasks by category
        - Group into dictionary: `[TaskCategory: [Task]]`
        - Sort tasks within each category by created date (newest first)
        - Filter out completed tasks (optional - show toggle)
    - [ ] Update `groupedTasks` published property
    - [ ] Trigger view refresh when grouping changes

- [ ] **Task 9: Add Empty State** (AC: #3)
    - [ ] Create `EmptyStateView.swift` component
    - [ ] Show when no tasks exist:
        - Icon (e.g., checklist illustration)
        - Message: "No tasks yet"
        - Subtitle: "Tap + to create your first task"
        - Optional: "Or complete the onboarding quiz" (if not done)
    - [ ] Add to `TaskListView` when `tasks.isEmpty`

- [ ] **Task 10: Wire Up Navigation** (AC: #1, #2)
    - [ ] Connect "+" button to present `CreateTaskView` as modal sheet
    - [ ] Pass `CreateTaskViewModel` to `CreateTaskView`
    - [ ] Handle sheet dismissal on save or cancel
    - [ ] Refresh task list after new task created
    - [ ] Show success feedback (subtle animation or toast)

- [ ] **Task 11: Write Unit Tests** (AC: #1, #2, #3, #4)
    - [ ] Create `TaskListViewModelTests.swift`
    - [ ] Test `fetchTasks()` - verify tasks loaded from service
    - [ ] Test `groupTasksByCategory()` - verify correct grouping
    - [ ] Test empty state - verify behavior when no tasks
    - [ ] Create `CreateTaskViewModelTests.swift`
    - [ ] Test `validateInput()` - valid and invalid inputs
    - [ ] Test `createTask()` - verify service called with correct params
    - [ ] Mock `TaskService` to avoid Core Data dependency

- [ ] **Task 12: Manual Testing & Validation** (AC: #1, #2, #3, #4)
    - [ ] Launch app and navigate to task list screen
    - [ ] Verify empty state shows when no tasks
    - [ ] Tap "+" button, verify create sheet appears
    - [ ] Create task:
        - Enter title: "Test task"
        - Select category: Work
        - Tap Save
    - [ ] Verify task appears in list under Work category
    - [ ] Create tasks in each category (Work, Personal, Health)
    - [ ] Verify tasks grouped correctly by category
    - [ ] Verify category headers show correct icons and counts
    - [ ] Test pull-to-refresh
    - [ ] Test validation:
        - Try to save with empty title (should fail)
        - Try to save with 1-2 character title (should fail)
    - [ ] Test cancel button dismisses sheet without saving

## Dev Notes

### Architecture Requirements

**From `architecture.md`:**
- **MVVM Pattern:** ViewModels manage state, Views display data
- **Service Layer:** `TaskService` encapsulates business logic
- **Repository Pattern:** `TaskRepository` handles Core Data operations
- **Dependency Injection:** Services injected into ViewModels via protocols

**From `epics.md`:**
- Implements FR1: Create tasks manually via text input
- Implements FR4: Assign tasks to preset categories
- Implements FR6: View all active tasks grouped by category
- Prerequisites: Story 1.2 (Core Data), Story 1.3 (Service Layer), Story 2.4 (Onboarding)

### Technical Specifications

**Task Creation Flow:**
```
User Input → CreateTaskViewModel
    ↓
TaskService.createTask()
    ↓
TaskRepository.createTask()
    ↓
Core Data Save
    ↓
Fetch Updated Tasks
    ↓
Update TaskListView
```

**Category Grouping:**
```swift
func groupTasksByCategory() {
    let grouped = Dictionary(grouping: tasks, by: { $0.category })
    self.groupedTasks = grouped.mapValues { tasks in
        tasks.sorted { $0.createdAt > $1.createdAt }
    }
}
```

**Task Display Order:**
- Primary: Group by category
- Secondary: Sort by creation date (newest first)
- Future: Sort by priority order (Story 5.1)

### File Structure Requirements

**New Files:**
```
Models/
├── Task.swift
└── TaskCategory.swift (if not exists from 2.4)

Views/Tasks/
├── TaskListView.swift
├── CreateTaskView.swift
└── TaskRowView.swift (component)

Views/Components/
└── EmptyStateView.swift

ViewModels/Tasks/
├── TaskListViewModel.swift
└── CreateTaskViewModel.swift

Services/
└── TaskService.swift (update)

2squareTests/
├── TaskListViewModelTests.swift
└── CreateTaskViewModelTests.swift
```

### Previous Story Intelligence

**From Story 1.2 (Core Data):**
- ✅ `TaskEntity` with all required fields exists
- ✅ `TaskRepository` with CRUD methods implemented
- Pattern: Repository async methods, error handling

**From Story 1.3 (Service Layer):**
- ✅ `TaskServiceProtocol` defined
- ✅ Dependency injection patterns established
- Pattern: Protocol-first, inject via initializer

**From Story 2.4 (Onboarding Quiz):**
- ✅ `TaskCategory` enum exists
- ✅ Task creation logic exists (quiz creates focus tasks)
- Pattern: Can reuse task creation logic, add manual creation variant

### UI/UX Design

**TaskListView Layout:**
```
┌─────────────────────────┐
│   Tasks            [+]   │ ← Navigation bar
├─────────────────────────┤
│ 💼 Work (3)             │ ← Category header
│   ⬜ Review proposal    │
│   ⬜ Draft report       │
│   ◧ Team meeting        │ ← In progress task
├─────────────────────────┤
│ 🏠 Personal (2)         │
│   ⬜ Buy groceries      │
│   ◼ Call mom            │ ← Completed (strikethrough in 3.3)
├─────────────────────────┤
│ 💪 Health (1)           │
│   ⬜ Workout session     │
└─────────────────────────┘
```

**CreateTaskView Layout:**
```
┌─────────────────────────┐
│  New Task               │ ← Sheet header
│  Cancel         Save    │ ← Action buttons
├─────────────────────────┤
│  Title *                │
│  ┌───────────────────┐ │
│  │ Enter task title  │ │ ← TextField
│  └───────────────────┘ │
│                         │
│  Description            │
│  ┌───────────────────┐ │
│  │ Add details...    │ │ ← Multiline TextField
│  │                   │ │
│  └───────────────────┘ │
│                         │
│  Category               │
│  [ 💼 Work ▼ ]         │ ← Picker
└─────────────────────────┘
```

### Validation Rules

**Title Validation:**
- Required: Yes
- Min length: 3 characters
- Max length: 200 characters
- Allowed: Alphanumeric, spaces, common punctuation
- Trim whitespace before validation

**Description Validation:**
- Required: No
- Max length: 1000 characters
- Multiline: Yes

**Category Validation:**
- Required: Yes (default to .work)
- Options: Work, Personal, Health only

### Testing Strategy

**Unit Tests:**
- ViewModels: State management, validation, service calls
- Service: Task creation logic, error handling
- Mock dependencies to isolate components

**Manual Tests:**
- Happy path: Create tasks in all categories
- Validation: Empty title, short title, long title
- UI: Category grouping, empty state, pull-to-refresh
- Navigation: Sheet presentation, dismissal, refresh

### Performance Considerations

- Fetch tasks on view appear (async, don't block UI)
- Group tasks in ViewModel (not in View)
- Use `List` lazy loading (SwiftUI handles efficiently)
- Limit initial fetch to active tasks only (not queued, future optimization)

### Security & Privacy

- All tasks linked to authenticated user (via `user_id`)
- RLS policies prevent cross-user access (Supabase)
- Local Core Data encrypted by iOS
- No sensitive data in task titles (user's responsibility)

### Future Compatibility

- Task row component reused in focus view (Story 5.2)
- Category system extends to AI task extraction (Story 4.4)
- Triage checkbox added in Story 3.3
- Edit/delete functionality added in Story 3.2
- Queue system added in Story 3.5

### References

- [Epic 3 Context](docs/epic-3-context.md#story-31)
- [Architecture](docs/architecture.md#project-structure--boundaries)
- [Story 1.2 - Core Data](docs/sprint-artifacts/1-2-core-data-stack-implementation.md)
- [Story 2.4 - Quiz](docs/sprint-artifacts/2-4-onboarding-quiz.md)

## Dev Agent Record

### Context Reference

- `docs/epics.md` - Story 3.1 (FR1, FR4, FR6)
- `docs/architecture.md` - MVVM and service patterns
- `docs/sprint-artifacts/1-2-core-data-stack-implementation.md` - Repository
- `docs/sprint-artifacts/1-3-initial-service-layer-dependency-injection.md` - Services

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)

### Debug Log References

(To be filled by Dev Agent during implementation)

### Completion Notes List

(To be filled by Dev Agent during implementation)

### File List

(To be filled by Dev Agent during implementation)
