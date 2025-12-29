/# Epic 1 Technical Context: Foundation & Core Setup

**Author:** Winston (Architect)
**Date:** 2025-12-13
**Epic:** 1 - Foundation & Core Setup

---

## 1. Objective

This document provides the technical context and implementation guidelines required for a developer (Amelia) to successfully complete all stories within Epic 1. The goal is to establish a robust, scalable, and testable foundation for the TriageToDo iOS application, strictly adhering to the decisions outlined in the `architecture.md` and `project_context.md` documents.

## 2. Architectural Decisions & Patterns to Enforce

The implementation of this epic MUST follow these core architectural patterns:

- **MVVM (Model-View-ViewModel):** All UI components will be built using this pattern. Stories in this epic will primarily focus on creating the initial Models, Services, and their supporting infrastructure.
- **Dependency Injection via Protocols:** All services (`TaskService`, `AuthService`, etc.) must be defined first by a protocol (e.g., `TaskServiceProtocol`). ViewModels will depend on these protocols, not concrete classes, allowing for easy mocking in unit tests.
- **Offline-First:** The application's source of truth for tasks and time entries is the local Core Data database. This must be established from the very beginning.
- **Swift Concurrency:** Use `async/await` for all asynchronous operations, especially within the service layer.

## 3. Story-Specific Technical Guidance

### Story 1.1: Project Initialization & Dependency Setup

- **Action:** Open the existing `2square` Xcode project.
- **Dependency:** Add the `supabase-swift` library using Swift Package Manager (SPM). Ensure it is added to the main `2square` application target.
- **Verification:** Confirm that the project compiles successfully after adding the dependency. The file structure should already align with the `architecture.md`, but verify that the core `Models`, `Views`, `ViewModels`, and `Services` directories exist.

### Story 1.2: Core Data Stack Implementation

- **Entity Creation:** In the `.xcdatamodeld` file, define two entities:
    1.  `TaskEntity`: Attributes should include `id` (UUID, unique), `title` (String), `task_description` (String, optional), `created_at` (Date), `is_focus` (Bool), `priority_order` (Int16), `is_queued` (Bool), `state` (String, for ⬜/◧/◼).
    2.  `TimeEntryEntity`: Attributes should include `id` (UUID, unique), `start_time` (Date), `end_time` (Date, optional), `total_duration` (Double).
    -   **Relationship:** Establish a one-to-many relationship from `TaskEntity` to `TimeEntryEntity` (a task can have multiple time entries).
- **CoreDataStack:** Create a `CoreDataStack.swift` file. This class will be a singleton responsible for initializing the `NSPersistentContainer` and providing access to the `viewContext`.
- **Repository Pattern:** Create a `TaskRepository.swift` file within the `Data/Repositories` directory. This repository will encapsulate all Core Data fetch and save operations for `TaskEntity` and `TimeEntryEntity`. It should not contain any business logic, only data access logic.

### Story 1.3: Initial Service Layer & Dependency Injection

- **Protocols:**
    - Create a `TaskServiceProtocol.swift` file. It should define functions for creating, fetching, updating, and deleting tasks (e.g., `func createTask(title: String) async throws`). These functions will interact with the `TaskRepository`.
    - Create placeholder protocols for future services like `AuthServiceProtocol.swift` and `AIServiceProtocol.swift` to establish the pattern early.
- **Concrete Services:**
    - Create a `TaskService.swift` class that conforms to `TaskServiceProtocol`. This class will be initialized with a dependency on the `TaskRepository`.
- **Dependency Injection:** No complex framework is needed. A simple service container or manual injection in the `_squareApp.swift` file is sufficient for now. The goal is that any ViewModel requiring the `TaskService` can receive an instance conforming to `TaskServiceProtocol`.

### Story 1.4: Basic App Permissions

- **Implementation:** This does not require a complex service. Use standard iOS frameworks (`AVFoundation` for microphone, `UserNotifications` for notifications).
- **Timing:** The permission prompts should **not** be triggered on the first app launch. Instead, they should be requested contextually:
    - **Microphone:** Request permission only when the user taps the "Record Voice" button for the first time.
    - **Notifications:** Request permission when the user first sets a reminder or when the app explains features that use notifications (e.g., timer alerts).
- **Graceful Handling:** The code must handle the case where the user denies permission. For the microphone, the "Record Voice" button should be disabled or should lead to an alert explaining how to enable the permission in Settings.

## 4. Testing Considerations for This Epic

- The `CoreDataStack` can be initialized with an in-memory store for fast and isolated testing.
- When testing services (e.g., `TaskService`), inject a mock version of the `TaskRepository` to avoid hitting the actual database.
- ViewModels should be tested by injecting mock services conforming to the defined protocols.

By following these guidelines, Epic 1 will establish a clean, maintainable, and testable foundation for all future development.
