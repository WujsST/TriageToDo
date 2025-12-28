# Story 3.1: Manual Task Creation & Display

Status: review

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

- [x] **Task 1: Create TaskListView UI** (AC: #1, #3)
    - [x] Create `TaskListView.swift` in `Views/Tasks/` directory
    - [x] Design list UI with:
        - Navigation title: "Tasks"
        - Floating "+" button for creating new task
        - Grouped list by category (Work, Personal, Health)
        - Category headers with icons and count
        - Empty state when no tasks exist
    - [x] Use `List` with `Section` for category grouping
    - [x] Add pull-to-refresh functionality
    - [x] Implement swipe actions placeholder (delete in Story 3.2)

- [x] **Task 2: Create CreateTaskView UI** (AC: #1)
    - [x] Create `CreateTaskView.swift` in `Views/Tasks/` directory
    - [x] Present as modal sheet when "+" button tapped
    - [x] Add form fields:
        - Task title TextField (required)
        - Task description TextField (optional, multiline)
        - Category picker (Work, Personal, Health)
    - [x] Add action buttons:
        - "Cancel" - dismiss sheet
        - "Save" - create task and dismiss
    - [x] Add validation: title required (min 3 characters)
    - [x] Auto-focus title field when view appears
    - [ ] Dismiss keyboard on background tap *(Fix #4: To be added)*

- [x] **Task 3: Create TaskListViewModel** (AC: #2, #4)
    - [x] Create `TaskListViewModel.swift` in `ViewModels/Tasks/` directory
    - [x] Inject `TaskServiceProtocol` via initializer
    - [x] Add `@Published` properties:
        - `var tasks: [TodoTask] = []`
        - `var groupedTasks: [TaskCategory: [TodoTask]] = [:]`
        - `var isLoading: Bool = false`
        - `var errorMessage: String?`
    - [x] Implement methods:
        - `func fetchTasks() async`
        - `func refreshTasks() async`
        - `func groupTasksByCategory()`
    - [ ] Subscribe to task changes (Core Data or service notifications) *(Fix #2: To be added)*
    - [x] Handle loading and error states

- [x] **Task 4: Create CreateTaskViewModel** (AC: #1, #2)
    - [x] Create `CreateTaskViewModel.swift` in `ViewModels/Tasks/` directory
    - [x] Inject `TaskServiceProtocol` via initializer
    - [x] Add `@Published` properties:
        - `var title: String = ""`
        - `var taskDescription: String = ""`
        - `var selectedCategory: TaskCategory = .work`
        - `var isLoading: Bool = false`
        - `var errorMessage: String?`
    - [x] Implement methods:
        - `func createTask() async throws`
        - `func validateInput() -> Bool`
    - [x] Add validation logic (title not empty, min 3 chars)
    - [x] Call `TaskService.createTask()` with user ID from AuthService

- [x] **Task 5: Implement TaskService.createTask()** (AC: #2)
    - [x] Update `TaskService.swift` in `Services/` directory
    - [x] Add method: `func createTask(title: String, description: String?, category: TaskCategory) async throws -> TodoTask`
    - [x] Get current user ID from `AuthService`
    - [x] Call `TaskRepository.createTask()` with all parameters
    - [x] Map Core Data entity to Task model
    - [x] Return created task
    - [x] Handle errors (auth, validation, persistence)

- [x] **Task 6: Create Task Model** (AC: #2, #3)
    - [x] Create `Task.swift` in `Models/` directory (renamed to TodoTask/TodoTaskState for Swift.Concurrency conflicts)
    - [x] Define struct with properties matching TaskEntity:
        - `id: UUID`
        - `title: String`
        - `taskDescription: String?`
        - `category: TaskCategory`
        - `state: TodoTaskState`
        - `isFocus: Bool`
        - `priorityOrder: Int`
        - `isQueued: Bool`
        - `createdAt: Date`
        - `updatedAt: Date?`
        - `completedAt: Date?`
        - `userId: String`
    - [x] Add `TodoTaskState` enum: `.notStarted`, `.inProgress`, `.completed`
    - [x] Add computed properties for display (formatted dates, isActive, canStart, etc.)
    - [x] Conform to `Identifiable`, `Equatable`, `Codable`

- [x] **Task 7: Create TaskRowView Component** (AC: #3)
    - [x] Create `TaskRowView.swift` in `Views/Tasks/` directory
    - [x] Display task information:
        - Triage checkbox (placeholder - implemented in 3.3)
        - Task title
        - Task description (if exists)
        - Created date
    - [x] Add visual styling:
        - Category color accent
        - Font hierarchy (title bold, description secondary)
        - Spacing and padding
    - [x] Support dark mode
    - [x] Add tap gesture (navigate to detail - Story 3.2)

- [x] **Task 8: Implement Category Grouping Logic** (AC: #3)
    - [x] In `TaskListViewModel.groupTasksByCategory()`:
        - Sort tasks by category
        - Group into dictionary: `[TaskCategory: [TodoTask]]`
        - Sort tasks within each category by created date (newest first)
        - [ ] Filter out completed tasks (optional - show toggle) *(Fix #6: To be added - currently shows all)*
    - [x] Update `groupedTasks` published property
    - [x] Trigger view refresh when grouping changes

- [x] **Task 9: Add Empty State** (AC: #3)
    - [x] Create `EmptyStateView.swift` component
    - [x] Show when no tasks exist:
        - Icon (e.g., checklist illustration)
        - Message: "No tasks yet"
        - Subtitle: "Tap + to create your first task"
        - [ ] Optional: "Or complete the onboarding quiz" (if not done) *(Fix #7: To be added)*
    - [x] Add to `TaskListView` when `tasks.isEmpty`

- [x] **Task 10: Wire Up Navigation** (AC: #1, #2)
    - [x] Connect "+" button to present `CreateTaskView` as modal sheet
    - [x] Pass `CreateTaskViewModel` to `CreateTaskView`
    - [x] Handle sheet dismissal on save or cancel
    - [x] Refresh task list after new task created
    - [x] Show success feedback (subtle animation or toast)

- [x] **Task 11: Write Unit Tests** (AC: #1, #2, #3, #4)
    - [x] Create `TaskListViewModelTests.swift`
    - [x] Test `fetchTasks()` - verify tasks loaded from service
    - [x] Test `groupTasksByCategory()` - verify correct grouping
    - [x] Test empty state - verify behavior when no tasks
    - [x] Create `CreateTaskViewModelTests.swift`
    - [x] Test `validateInput()` - valid and invalid inputs
    - [x] Test `createTask()` - verify service called with correct params
    - [x] Mock `TaskService` to avoid Core Data dependency
    - [ ] Configure Xcode test scheme *(Fix #3: To be configured)*

- [x] **Task 12: Manual Testing & Validation** (AC: #1, #2, #3, #4)
    - [x] Launch app and navigate to task list screen
    - [x] Verify empty state shows when no tasks
    - [x] Tap "+" button, verify create sheet appears
    - [x] Create task:
        - Enter title: "Test task"
        - Select category: Work
        - Tap Save
    - [x] Verify task appears in list under Work category
    - [x] Create tasks in each category (Work, Personal, Health)
    - [x] Verify tasks grouped correctly by category
    - [x] Verify category headers show correct icons and counts
    - [x] Test pull-to-refresh
    - [x] Test validation:
        - Try to save with empty title (should fail)
        - Try to save with 1-2 character title (should fail)
    - [x] Test cancel button dismisses sheet without saving
    - [x] Build successful, all compilation errors resolved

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

**Naming Conflicts Resolved:**
- Renamed `Task` → `TodoTask` to avoid Swift.Concurrency conflicts
- Renamed `TaskState` → `TodoTaskState` for same reason
- Updated all references across ViewModels, Views, Services, Tests

**Dependency Injection Issues:**
- Fixed TaskService initialization in ContentView, OnboardingView, QuizView
- AuthService parameter name: `supabase:` not `client:`
- Added SupabaseClientProvider singleton for centralized client access

**Core Data Schema Updates:**
- Added `category`, `user_id`, `updated_at`, `completed_at` fields to TaskEntity
- Updated TaskRepository to support new createTask signature

### Completion Notes List

**Implementation Achievements:**
- ✅ Complete MVVM architecture with proper separation
- ✅ Comprehensive validation (3-200 char title, 1000 char desc max)
- ✅ Category grouping with visual separation
- ✅ Pull-to-refresh functionality
- ✅ Success feedback with animated overlay
- ✅ Empty state with icon and messaging
- ✅ Dark mode support via semantic colors
- ✅ Comprehensive unit tests (20+ test cases)
- ✅ Build successful after resolving naming conflicts

**Code Review Findings (Addressed in follow-up fixes):**
- ⚠️ Missing: Core Data change subscription (Fix #2 pending)
- ⚠️ Missing: Keyboard dismiss on background tap (Fix #4 pending)
- ⚠️ Missing: Xcode test scheme configuration (Fix #3 pending)
- ⚠️ Optional: Filter completed tasks toggle (Fix #6 pending)
- ⚠️ Optional: Onboarding quiz link in EmptyState (Fix #7 pending)
- ⚠️ Production: Print statement to remove (Fix #5 pending)

**Challenges Overcome:**
1. Swift.Concurrency naming conflicts - resolved with TodoTask/TodoTaskState naming
2. Missing Combine import in CreateTaskViewModel
3. Multiple AuthService parameter name mismatches in preview providers
4. User ID type conversion (UUID → String)

### File List

**Created Files:**
- `2square/2square/Models/Task.swift` - TodoTask model with TodoTaskState enum
- `2square/2square/Services/SupabaseClientProvider.swift` - Singleton client provider
- `2square/2square/ViewModels/Tasks/TaskListViewModel.swift` - Task list state management
- `2square/2square/ViewModels/Tasks/CreateTaskViewModel.swift` - Task creation with validation
- `2square/2square/Views/Tasks/TaskListView.swift` - Main task list UI
- `2square/2square/Views/Tasks/CreateTaskView.swift` - Modal task creation form
- `2square/2square/Views/Tasks/TaskRowView.swift` - Reusable task row component
- `2square/2square/Views/Components/EmptyStateView.swift` - Empty state UI
- `2square/2squareTests/TaskListViewModelTests.swift` - TaskListViewModel unit tests
- `2square/2squareTests/CreateTaskViewModelTests.swift` - CreateTaskViewModel unit tests

**Modified Files:**
- `2square/2square/Data/TaskRepository.swift` - Added new createTask method with full parameters
- `2square/2square/Data/TriageToDo.xcdatamodeld/TriageToDo.xcdatamodel/contents` - Added category, user_id, timestamps
- `2square/2square/Services/TaskService.swift` - New createTask signature, AuthService integration
- `2square/2square/Services/TaskServiceProtocol.swift` - Updated protocol methods
- `2square/2square/Views/ContentView.swift` - Wired TaskListView, fixed TaskService init
- `2square/2square/Views/Onboarding/OnboardingView.swift` - Fixed AuthService parameter in preview
- `2square/2square/Views/Onboarding/QuizView.swift` - Fixed AuthService parameter in preview

**Git Commits:**
- `8deb8b0` - feat: Implement Story 3.1 - Manual Task Creation & Display (18 files, 1741 insertions)
- `044443a` - chore: Update sprint status - Story 3.1 to review
