# Story 3.4: Enforce Single 'In Progress' Task

Status: ready-for-dev

## Story

As a user,
I want the app to prevent me from starting a new task while another is already in progress,
so that I am forced to focus on one thing at a time.

## Acceptance Criteria

1. **Given** a task is currently in the 'In Progress' (◧) state, **when** I attempt to tap the checkbox of another task to start it, **then** the action is blocked.
2. **Given** the single-in-progress rule, **when** I try to violate it, **then** an alert or toast message appears, stating "Only ONE task can be in progress. Complete or pause the current task first."
3. **Given** the in-progress task, **when** I complete it (◧→◼), **then** I can start a different task.
4. **Given** this logic is global, **when** it is implemented, **then** it prevents multiple in-progress tasks anywhere in the app.

## Tasks / Subtasks

- [ ] **Task 1: Create TaskStateManager Service** (AC: #4)
    - [ ] Create `TaskStateManager.swift` in `Services/` directory
    - [ ] Implement as singleton or injectable service
    - [ ] Add property: `@Published var currentInProgressTask: Task?`
    - [ ] Add methods:
        - `func canStartTask() -> Bool`
        - `func startTask(_ task: Task) throws`
        - `func completeTask(_ task: Task)`
    - [ ] Fetch current in-progress task on init
    - [ ] Subscribe to task state changes

- [ ] **Task 2: Update TriageCheckbox Logic** (AC: #1, #2)
    - [ ] Inject `TaskStateManager` into components
    - [ ] Before ⬜→◧ transition, check `canStartTask()`
    - [ ] If false, show alert and prevent transition
    - [ ] If true, allow transition and update `currentInProgressTask`

- [ ] **Task 3: Create Alert Component** (AC: #2)
    - [ ] Add alert to TaskListView or TriageCheckbox
    - [ ] Title: "Only One Task at a Time"
    - [ ] Message: "Complete or pause your current task first."
    - [ ] Button: "OK"
    - [ ] Optional: Add "View Current Task" action

- [ ] **Task 4: Update TaskListViewModel** (AC: #1, #4)
    - [ ] Inject `TaskStateManager`
    - [ ] Before state update, validate with `canStartTask()`
    - [ ] Throw error if validation fails
    - [ ] Update UI to show alert

- [ ] **Task 5: Add Database Constraint Check** (AC: #4)
    - [ ] In `TaskService.updateTaskState()`:
        - Query for existing in-progress tasks
        - If count > 0 and trying to start new task, throw error
    - [ ] Server-side validation (prevents race conditions)

- [ ] **Task 6: Write Unit Tests** (AC: #1, #2, #3, #4)
    - [ ] Create `TaskStateManagerTests.swift`
    - [ ] Test `canStartTask()` returns false when task in progress
    - [ ] Test `canStartTask()` returns true when no task in progress
    - [ ] Test starting second task throws error
    - [ ] Test completing task allows starting new task

- [ ] **Task 7: Manual Testing** (AC: #1, #2, #3, #4)
    - [ ] Create multiple tasks
    - [ ] Start task A (⬜→◧)
    - [ ] Try to start task B - verify blocked with alert
    - [ ] Complete task A (◧→◼)
    - [ ] Start task B - verify allowed

## Dev Notes

### Architecture Requirements

**From `epics.md`:**
- Implements FR14: Enforce only ONE task in ◧ state
- Implements FR15: Prevent marking second task as ◧
- Prerequisites: Story 3.3 (Triage checkbox exists)

### Technical Specifications

**Single-Task-In-Progress Rule:**
```
State Check Before ⬜→◧:
├── Query: COUNT(tasks WHERE state = in_progress)
├── If count = 0: Allow transition
└── If count > 0: Block transition + show alert
```

### File Structure

**New Files:**
```
Services/
└── TaskStateManager.swift

2squareTests/
└── TaskStateManagerTests.swift
```

### References

- [Epic 3](docs/epics.md#story-34)
- [Story 3.3](docs/sprint-artifacts/3-3-implement-triage-checkbox-ui-logic.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
