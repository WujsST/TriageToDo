# Story 1.3: Initial Service Layer & Dependency Injection

Status: ready-for-dev

## Story

As a developer,
I want a basic service layer and a way to inject dependencies,
so that ViewModels can be decoupled from concrete service implementations, making them testable.

## Acceptance Criteria

1. **Given** the project structure, **when** the app is built, **then** protocols are defined for `AuthServiceProtocol`, `TaskServiceProtocol`, etc.
2. **Given** the service protocols, **when** concrete implementations are created, **then** `AuthService` and `TaskService` classes implementing these protocols are created in the `Services/` directory.
3. **Given** the dependency injection system, **when** ViewModels are initialized, **then** a basic dependency injection mechanism is set up (e.g., passing services in initializers or using a simple service locator).
4. **Given** the service layer, **when** tests are written, **then** ViewModels can be tested with mock services conforming to the defined protocols.

## Tasks / Subtasks

- [ ] **Task 1: Create TaskServiceProtocol** (AC: #1)
    - [ ] Create `TaskServiceProtocol.swift` file in `Services/` directory
    - [ ] Define protocol with async methods for task operations:
        - `func createTask(title: String, description: String?, category: String) async throws -> Task`
        - `func fetchAllTasks() async throws -> [Task]`
        - `func fetchFocusTasks() async throws -> [Task]`
        - `func updateTask(_ task: Task) async throws`
        - `func deleteTask(id: UUID) async throws`
        - `func setTaskFocus(id: UUID, isFocus: Bool) async throws`
        - `func updateTaskState(id: UUID, state: TaskState) async throws`
    - [ ] Define `Task` model struct in `Models/Task.swift`:
        - `id: UUID`
        - `title: String`
        - `description: String?`
        - `category: TaskCategory`
        - `state: TaskState`
        - `isFocus: Bool`
        - `priorityOrder: Int`
        - `isQueued: Bool`
        - `createdAt: Date`
        - `userId: String`
    - [ ] Define `TaskState` enum: `.notStarted`, `.inProgress`, `.completed`
    - [ ] Define `TaskCategory` enum: `.work`, `.personal`, `.health`

- [ ] **Task 2: Implement TaskService** (AC: #2)
    - [ ] Create `TaskService.swift` file in `Services/` directory
    - [ ] Implement class conforming to `TaskServiceProtocol`
    - [ ] Add dependency on `TaskRepositoryProtocol` via initializer
    - [ ] Implement all protocol methods by calling repository layer
    - [ ] Add business logic for task state validation
    - [ ] Implement "single in-progress task" rule check
    - [ ] Handle conversion between Core Data entities and domain models
    - [ ] Add proper error handling with custom `TaskServiceError` enum

- [ ] **Task 3: Create AuthServiceProtocol** (AC: #1)
    - [ ] Create `AuthServiceProtocol.swift` file in `Services/` directory
    - [ ] Define protocol with async methods for authentication:
        - `func signIn(email: String, password: String) async throws -> User`
        - `func signUp(email: String, password: String) async throws -> User`
        - `func signInWithApple() async throws -> User`
        - `func signInWithGoogle() async throws -> User`
        - `func signOut() async throws`
        - `func resetPassword(email: String) async throws`
        - `func getCurrentUser() async -> User?`
        - `var authStatePublisher: AnyPublisher<AuthState, Never> { get }`
    - [ ] Define `User` model struct in `Models/User.swift`:
        - `id: String`
        - `email: String`
        - `displayName: String?`
        - `createdAt: Date`
        - `subscriptionTier: SubscriptionTier`
    - [ ] Define `AuthState` enum: `.authenticated(User)`, `.unauthenticated`
    - [ ] Define `SubscriptionTier` enum: `.free`, `.basic`, `.pro`

- [ ] **Task 4: Implement AuthService Stub** (AC: #2)
    - [ ] Create `AuthService.swift` file in `Services/` directory
    - [ ] Implement class conforming to `AuthServiceProtocol`
    - [ ] Add stub implementations that throw `NotImplementedError` for now
    - [ ] Implement `authStatePublisher` using `PassthroughSubject`
    - [ ] Add initialization logic to check if user is authenticated on app launch
    - [ ] Note: Full Supabase integration will be implemented in Story 2.2

- [ ] **Task 5: Create Simple Dependency Container** (AC: #3)
    - [ ] Create `DependencyContainer.swift` file in root directory
    - [ ] Implement as a singleton class with `static let shared = DependencyContainer()`
    - [ ] Add lazy properties for services:
        - `var taskService: TaskServiceProtocol`
        - `var authService: AuthServiceProtocol`
        - `var permissionManager: PermissionManagerProtocol`
    - [ ] Initialize services with required dependencies (repositories)
    - [ ] Provide factory methods for creating ViewModels with injected services
    - [ ] Keep it simple - no complex DI framework needed for MVP

- [ ] **Task 6: Update CoreDataStack Integration** (AC: #2)
    - [ ] Ensure `TaskRepository` is accessible via dependency container
    - [ ] Verify `CoreDataStack.shared` is properly initialized in `_squareApp.swift`
    - [ ] Create initialization order: CoreDataStack → Repositories → Services → ViewModels

- [ ] **Task 7: Create Example ViewModel with DI** (AC: #3, #4)
    - [ ] Create `TaskListViewModel.swift` in `ViewModels/Tasks/` directory
    - [ ] Implement as `ObservableObject` class
    - [ ] Add `@Published` properties:
        - `tasks: [Task] = []`
        - `isLoading: Bool = false`
        - `errorMessage: String?`
    - [ ] Inject `TaskServiceProtocol` via initializer
    - [ ] Implement methods:
        - `func loadTasks() async`
        - `func createTask(title: String, category: TaskCategory) async`
        - `func deleteTask(id: UUID) async`
    - [ ] Demonstrate service layer usage pattern

- [ ] **Task 8: Write Unit Tests for Services** (AC: #4)
    - [ ] Create `TaskServiceTests.swift` in `2squareTests/Services/` directory
    - [ ] Create mock `MockTaskRepository` conforming to `TaskRepositoryProtocol`
    - [ ] Test `TaskService` methods with mocked repository
    - [ ] Verify business logic (state validation, single in-progress rule)
    - [ ] Test error handling paths
    - [ ] Create `TaskListViewModelTests.swift` in `2squareTests/ViewModels/` directory
    - [ ] Create mock `MockTaskService` conforming to `TaskServiceProtocol`
    - [ ] Test ViewModel methods with mocked service
    - [ ] Verify `@Published` properties update correctly

- [ ] **Task 9: Documentation & Validation** (AC: #1, #2, #3)
    - [ ] Document dependency injection pattern in code comments
    - [ ] Create architecture diagram showing: ViewModel → Service → Repository → CoreData
    - [ ] Run all unit tests and confirm 100% pass rate
    - [ ] Build and run app to verify no runtime errors
    - [ ] Verify dependency container properly initializes all services

## Dev Notes

### Architecture Requirements

**From `architecture.md`:**
- **MVVM Pattern:** ViewModels depend on service protocols, services encapsulate business logic
- **Dependency Injection via Protocols:** All services defined as protocols first, concrete implementations second
- **Repository Pattern:** Services call repositories, repositories call Core Data (no direct Core Data in services)
- **Swift Concurrency:** All service methods use `async/await` for asynchronous operations
- **Combine Framework:** Use `@Published` for reactive state management in ViewModels

**From `epic-1-context.md`:**
- Services must be defined by protocols for easy mocking in tests
- ViewModels will depend on protocols, not concrete classes
- No complex DI framework needed - simple service container sufficient
- All services initialized with repository dependencies

### Technical Specifications

**Service Layer Architecture:**
```
ViewModel (UI Layer)
    ↓ depends on
Service Protocol (Abstraction)
    ↓ implemented by
Service Implementation (Business Logic)
    ↓ depends on
Repository Protocol (Data Access)
    ↓ implemented by
Repository Implementation (Core Data)
```

**Dependency Injection Pattern:**
```swift
// Simple container approach
class DependencyContainer {
    static let shared = DependencyContainer()

    lazy var taskService: TaskServiceProtocol = {
        TaskService(repository: TaskRepository(coreDataStack: CoreDataStack.shared))
    }()

    func makeTaskListViewModel() -> TaskListViewModel {
        TaskListViewModel(taskService: taskService)
    }
}

// ViewModel usage
struct TaskListView: View {
    @StateObject private var viewModel = DependencyContainer.shared.makeTaskListViewModel()
}
```

**Business Logic Example:**
```swift
class TaskService: TaskServiceProtocol {
    private let repository: TaskRepositoryProtocol

    init(repository: TaskRepositoryProtocol) {
        self.repository = repository
    }

    func updateTaskState(id: UUID, state: TaskState) async throws {
        // Business rule: only one task can be in-progress
        if state == .inProgress {
            let inProgressTasks = try await repository.fetchTasksByState(.inProgress)
            guard inProgressTasks.isEmpty else {
                throw TaskServiceError.multipleInProgressTasksNotAllowed
            }
        }

        try await repository.updateTaskState(id: id, state: state)
    }
}
```

### File Structure Requirements

**New Files to Create:**
```
Services/
├── TaskServiceProtocol.swift
├── TaskService.swift
├── AuthServiceProtocol.swift
└── AuthService.swift

Models/
├── Task.swift
├── User.swift
├── TaskState.swift
├── TaskCategory.swift
└── SubscriptionTier.swift

ViewModels/
└── Tasks/
    └── TaskListViewModel.swift

DependencyContainer.swift

2squareTests/
├── Services/
│   └── TaskServiceTests.swift
├── ViewModels/
│   └── TaskListViewModelTests.swift
└── Mocks/
    ├── MockTaskRepository.swift
    └── MockTaskService.swift
```

### Previous Story Intelligence

**From Story 1.1 (Project Initialization):**
- ✅ Project structure verified - `Services/`, `ViewModels/`, `Models/` directories exist
- ✅ Swift Package Manager configured for dependencies

**From Story 1.2 (Core Data Stack):**
- ✅ Repository pattern established with `TaskRepository` and `TaskRepositoryProtocol`
- ✅ Core Data entities defined: `TaskEntity`, `TimeEntryEntity`
- ✅ Protocol-based design for testability proven effective
- ✅ Error handling pattern: custom error enums with underlying errors
- **Key Pattern:** Define protocol first, implement concrete class second

### Service Layer Responsibilities

**TaskService:**
- Enforces business rules (single in-progress task, task limits)
- Converts between Core Data entities and domain models
- Provides async API for ViewModels
- Handles task state transitions
- Manages task focus and priority
- Coordinates with repository layer

**AuthService:**
- Manages user authentication state
- Provides async authentication methods
- Publishes auth state changes via Combine
- Handles session persistence
- Coordinates with Supabase (Story 2.2)

**Key Principle:** Services contain business logic, repositories contain data access logic

### Domain Models vs Core Data Entities

**Separation of Concerns:**
- **Core Data Entities:** Data persistence layer (`TaskEntity`, `TimeEntryEntity`)
- **Domain Models:** Business logic layer (`Task`, `User`, used by services and ViewModels)
- **Conversion:** Services convert between entities and models

**Benefits:**
- ViewModels never see Core Data objects
- Domain models can be simple Swift structs (value types)
- Testing easier with simple structs vs NSManagedObject
- Clear layer boundaries

### Testing Strategy

**Service Layer Tests:**
- Use mock repositories that conform to protocols
- Test business logic independently of data layer
- Verify error handling and edge cases
- Test async operations using XCTest async support

**ViewModel Tests:**
- Use mock services that conform to protocols
- Test state management (`@Published` properties)
- Verify async method calls trigger correct state updates
- Test error presentation logic

**Test Example:**
```swift
class TaskServiceTests: XCTestCase {
    var sut: TaskService!
    var mockRepository: MockTaskRepository!

    override func setUp() {
        mockRepository = MockTaskRepository()
        sut = TaskService(repository: mockRepository)
    }

    func test_updateTaskState_whenInProgress_throwsErrorIfAnotherTaskInProgress() async throws {
        // Given
        mockRepository.tasksToReturn = [Task(state: .inProgress)]

        // When/Then
        await assertThrowsError(
            try await sut.updateTaskState(id: UUID(), state: .inProgress)
        ) { error in
            XCTAssertEqual(error as? TaskServiceError, .multipleInProgressTasksNotAllowed)
        }
    }
}
```

### Dependency Injection Best Practices

**Protocol-Based Injection:**
- Always inject protocols, never concrete types
- Makes testing trivial (create mock conforming to protocol)
- Enables swapping implementations without changing consumers

**Constructor Injection:**
- Pass dependencies via initializer (not properties)
- Makes dependencies explicit and required
- Prevents invalid states (service without repository)

**Simple Container:**
- No need for complex frameworks (Swinject, etc.) at this stage
- Singleton container with lazy-loaded services sufficient
- Factory methods for ViewModels ensure correct initialization

### Error Handling Patterns

**Service Errors:**
```swift
enum TaskServiceError: Error {
    case multipleInProgressTasksNotAllowed
    case taskNotFound
    case invalidTaskState
    case repositoryError(Error)
}
```

**Error Propagation:**
- Services throw errors, don't catch and ignore
- ViewModels catch errors and update `errorMessage` property
- Views display errors to user (alerts, toasts)

### Performance Considerations

- Services are lightweight - no heavy initialization
- Lazy loading in container prevents unnecessary creation
- Repository layer handles Core Data performance (background contexts)
- Async/await ensures UI remains responsive

### Security & Privacy

- Services layer is client-side only (no sensitive data)
- AuthService will handle Supabase tokens securely (Story 2.2)
- User data filtered by user_id at repository level
- No business logic should bypass service layer security checks

### Future Compatibility Notes

- Service protocols extensible for future features
- Additional services can follow same pattern (AIService, MonetizationService)
- DependencyContainer can be expanded as needed
- ViewModels remain decoupled from implementation details

### References

- [Epic 1 Technical Context](docs/epic-1-context.md#story-13-initial-service-layer--dependency-injection)
- [Architecture Decision Document](docs/architecture.md#frontend-architecture)
- [MVVM Pattern](docs/architecture.md#code-organization)
- [Story 1.2 - Repository Pattern](docs/sprint-artifacts/1-2-core-data-stack-implementation.md)

## Dev Agent Record

### Context Reference

- `docs/epic-1-context.md` - Service layer and dependency injection guidance
- `docs/epics.md` - Story 1.3 acceptance criteria
- `docs/architecture.md` - MVVM pattern, service architecture
- `docs/sprint-artifacts/1-2-core-data-stack-implementation.md` - Repository pattern examples

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)

### Debug Log References

(To be filled by Dev Agent during implementation)

### Completion Notes List

(To be filled by Dev Agent during implementation)

### File List

(To be filled by Dev Agent during implementation)
