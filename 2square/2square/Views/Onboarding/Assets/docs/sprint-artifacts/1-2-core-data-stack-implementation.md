# Story 1.2: Core Data Stack Implementation

Status: ready-for-dev

## Story

As a user,
I want my task data to be saved locally on my device,
so that the app works offline and my data is always available.

## Acceptance Criteria

1. **Given** the Xcode project, **when** the app launches, **then** a `CoreDataStack` is initialized and accessible via a singleton or dependency injection.
2. **Given** the Core Data model, **when** it is created, **then** it MUST contain initial entities for `TaskEntity` and `TimeEntryEntity` as defined in `Architecture.md` and `epic-1-context.md`.
3. **Given** Core Data operations, **when** they are executed (save, fetch, delete), **then** they MUST be encapsulated within a `TaskRepository` in the `Data/Repositories` directory.
4. **Given** the Core Data stack, **when** tests are written, **then** the stack MUST support an in-memory store for fast and isolated testing.

## Tasks / Subtasks

- [ ] **Task 1: Create Core Data Model (.xcdatamodeld)** (AC: #2)
    - [ ] Create a new `.xcdatamodeld` file named `TriageToDo.xcdatamodeld` in the `Data` directory
    - [ ] Define `TaskEntity` with the following attributes:
        - `id`: UUID, indexed, required
        - `title`: String, required
        - `task_description`: String, optional
        - `created_at`: Date, required, default: current timestamp
        - `is_focus`: Boolean, required, default: false
        - `priority_order`: Integer 16, required, default: 0
        - `is_queued`: Boolean, required, default: false
        - `state`: String, required, default: "not_started" (values: "not_started", "in_progress", "completed")
        - `user_id`: String, required (for future multi-user support)
    - [ ] Define `TimeEntryEntity` with the following attributes:
        - `id`: UUID, indexed, required
        - `start_time`: Date, required
        - `end_time`: Date, optional
        - `total_duration`: Double, required, default: 0.0
    - [ ] Establish a one-to-many relationship from `TaskEntity` to `TimeEntryEntity`:
        - Name: `timeEntries` (on TaskEntity side)
        - Inverse: `task` (on TimeEntryEntity side)
        - Delete Rule: Cascade (deleting a task deletes its time entries)

- [ ] **Task 2: Implement CoreDataStack.swift** (AC: #1, #4)
    - [ ] Create `CoreDataStack.swift` file in the `Data` directory
    - [ ] Implement as a singleton with `static let shared = CoreDataStack()`
    - [ ] Initialize `NSPersistentContainer` with model name "TriageToDo"
    - [ ] Provide method to load persistent stores with completion handler
    - [ ] Expose `viewContext` property for UI operations (main thread)
    - [ ] Provide `backgroundContext` property for background operations
    - [ ] Implement `saveContext()` method with error handling
    - [ ] Add initializer parameter `inMemory: Bool = false` to support in-memory store for testing
    - [ ] When `inMemory` is true, configure persistent store to use `NSInMemoryStoreType`

- [ ] **Task 3: Create TaskRepository.swift** (AC: #3)
    - [ ] Create `TaskRepository.swift` file in the `Data/Repositories` directory
    - [ ] Implement protocol `TaskRepositoryProtocol` defining all CRUD operations
    - [ ] Implement concrete class `TaskRepository` conforming to the protocol
    - [ ] Add dependency injection: initialize with `CoreDataStack` (or use shared instance)
    - [ ] Implement async methods for:
        - `createTask(title: String, description: String?, category: String) async throws -> TaskEntity`
        - `fetchAllTasks() async throws -> [TaskEntity]`
        - `fetchFocusTasks() async throws -> [TaskEntity]`
        - `updateTask(_ task: TaskEntity) async throws`
        - `deleteTask(_ task: TaskEntity) async throws`
        - `createTimeEntry(for task: TaskEntity, startTime: Date) async throws -> TimeEntryEntity`
        - `updateTimeEntry(_ timeEntry: TimeEntryEntity, endTime: Date, duration: Double) async throws`
    - [ ] All operations MUST use `NSManagedObjectContext` from `CoreDataStack`
    - [ ] All save operations MUST call `CoreDataStack.saveContext()`
    - [ ] Add proper error handling for Core Data operations

- [ ] **Task 4: Write Unit Tests for CoreDataStack** (AC: #4)
    - [ ] Create `CoreDataStackTests.swift` in `2squareTests` target
    - [ ] Test initialization of in-memory Core Data stack
    - [ ] Test successful loading of persistent stores
    - [ ] Test `saveContext()` method with valid and invalid data
    - [ ] Verify that in-memory store does not persist data between test runs

- [ ] **Task 5: Write Unit Tests for TaskRepository** (AC: #3)
    - [ ] Create `TaskRepositoryTests.swift` in `2squareTests` target
    - [ ] Use in-memory Core Data stack for all tests
    - [ ] Test `createTask()` - verify task is saved with correct attributes
    - [ ] Test `fetchAllTasks()` - create multiple tasks and verify fetch returns all
    - [ ] Test `fetchFocusTasks()` - create mix of focus and non-focus tasks, verify only focus tasks returned
    - [ ] Test `updateTask()` - modify task attributes and verify changes persist
    - [ ] Test `deleteTask()` - delete task and verify it's removed from store
    - [ ] Test relationship: create task with time entries, verify cascade delete
    - [ ] Test error handling for invalid operations

- [ ] **Task 6: Integration Validation** (AC: #1, #2, #3)
    - [ ] Run all unit tests and confirm 100% pass rate
    - [ ] Build and run app on iOS Simulator
    - [ ] Verify app launches without crashes
    - [ ] Use Xcode's Core Data debugging tools to inspect the data model
    - [ ] Confirm `viewContext` is accessible from `CoreDataStack.shared`

## Dev Notes

### Architecture Requirements

**From `architecture.md`:**
- **Offline-First:** Core Data is the single source of truth for all task data
- **MVVM Pattern:** Repository layer encapsulates all data access, ViewModels never directly access Core Data
- **Dependency Injection:** Services and repositories must be injectable via protocols for testability
- **Swift Concurrency:** All repository methods must use `async/await` patterns

**From `epic-1-context.md`:**
- Core Data model MUST match exactly the entity definitions specified
- `CoreDataStack` is a singleton responsible for initializing `NSPersistentContainer`
- Repository pattern encapsulates ALL Core Data operations - no business logic in repository
- Testing MUST use in-memory store to ensure fast, isolated tests

### Technical Specifications

**Core Data Stack Configuration:**
- Model Name: `TriageToDo`
- Container Type: `NSPersistentContainer`
- Store Type: `NSSQLiteStoreType` (production), `NSInMemoryStoreType` (testing)
- Concurrency: Main context for UI, background context for heavy operations

**TaskEntity State Machine:**
- Valid states: `"not_started"`, `"in_progress"`, `"completed"`
- State transitions: not_started → in_progress → completed
- Only ONE task can be in `"in_progress"` state at any time (enforced in service layer, not repository)

**Relationship Details:**
- TaskEntity.timeEntries ↔ TimeEntryEntity.task
- Delete Rule: Cascade (deleting task removes all time entries)
- Inverse relationship required for Core Data integrity

### File Structure Requirements

**New Files to Create:**
```
Data/
├── TriageToDo.xcdatamodeld/
│   └── TriageToDo.xcdatamodel
├── CoreDataStack.swift
└── Repositories/
    └── TaskRepository.swift

2squareTests/
├── CoreDataStackTests.swift
└── TaskRepositoryTests.swift
```

### Previous Story Intelligence

**From Story 1.1 (Project Initialization):**
- ✅ Project structure verified: `Models/`, `Views/`, `ViewModels/`, `Services/`, `Data/` directories exist
- ✅ Supabase dependency (`supabase-swift` v2.38.1) successfully added
- ✅ Build pipeline validated - project compiles successfully
- **Key Learning:** Programmatic modifications to `project.pbxproj` work for adding dependencies and configurations
- **Pattern Established:** All configuration changes should be validated with a test build

**Git Intelligence:**
- Last commit: `b7cda0c feat: Implement story 1.1 - Project setup and Supabase dependency`
- Previous work focused on infrastructure setup
- No existing Core Data implementation detected in codebase

### Testing Requirements

**Test Framework:** XCTest (Apple's native framework)
**Test Strategy:**
- Unit tests for `CoreDataStack` - test initialization, store loading, context management
- Unit tests for `TaskRepository` - test all CRUD operations with in-memory store
- Integration validation - manual verification of app launch and Core Data debugging

**Test Coverage Expectations:**
- 100% coverage of public methods in `CoreDataStack`
- 100% coverage of public methods in `TaskRepository`
- All error paths must be tested
- Relationship integrity (cascade delete) must be verified

**Test Naming Convention:**
- Format: `test_methodName_scenario_expectedResult`
- Example: `test_createTask_validInput_taskSavedSuccessfully`

### Performance Considerations

- In-memory stores for testing ensure sub-second test execution
- Background context should be used for batch operations (future stories)
- Main context must remain responsive - no blocking operations on UI thread
- Save operations should be batched when possible (implement in future optimization story)

### Security & Privacy

- Core Data stores are automatically encrypted by iOS FileProtection API
- No additional encryption required at this layer (already handled by OS)
- User ID field added to TaskEntity for future multi-user support
- All queries should filter by user_id when authentication is implemented (Story 2.2)

### Error Handling Patterns

**Repository Error Types:**
```swift
enum RepositoryError: Error {
    case saveFailed(underlying: Error)
    case fetchFailed(underlying: Error)
    case deleteFailed(underlying: Error)
    case invalidData
    case contextNotAvailable
}
```

**Error Propagation:**
- Repository methods throw errors - do not catch and ignore
- Service layer (Story 1.3) will handle errors and present to user
- All Core Data errors should be wrapped in custom error types for clarity

### Future Compatibility Notes

- User ID field prepared for Supabase sync (Epic 2)
- Time entry structure supports future timer recovery feature (Story 6.3)
- State field supports three-state Triage system (Story 3.3)
- Priority order field supports Harvard Box prioritization (Story 5.1)

### References

- [Architecture Decision Document](docs/architecture.md#data-architecture)
- [Epic 1 Technical Context](docs/epic-1-context.md#story-12-core-data-stack-implementation)
- [Project Structure](docs/architecture.md#project-structure--boundaries)
- [Apple Core Data Documentation](https://developer.apple.com/documentation/coredata)

## Dev Agent Record

### Context Reference

- `docs/epic-1-context.md` - Story-specific technical guidance
- `docs/epics.md` - Story acceptance criteria and prerequisites
- `docs/architecture.md` - Core Data architecture decisions
- `docs/sprint-artifacts/1-1-project-initialization-dependency-setup.md` - Previous story learnings

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)

### Debug Log References

(To be filled by Dev Agent during implementation)

### Completion Notes List

(To be filled by Dev Agent during implementation)

### File List

(To be filled by Dev Agent during implementation)
