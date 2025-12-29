# Story 3.3: Implement Triage Checkbox UI & Logic

Status: ready-for-dev

## Story

As a user,
I want to interact with the three-state Triage checkbox,
so I can track the true status of my work.

## Acceptance Criteria

1. **Given** a task in the `TaskListView`, **when** I tap the checkbox of a task in the 'Not Started' (⬜) state, **then** the task state changes to 'In Progress' (◧).
2. **Given** a task in 'In Progress' (◧) state, **when** I tap the checkbox, **then** the task state changes to 'Completed' (◼) and the task text is struck through.
3. **Given** state transitions, **when** they occur, **then** the UI provides light haptic feedback for ⬜→◧ and medium haptic for ◧→◼.
4. **Given** a completed task, **when** it is displayed, **then** the task title shows with strikethrough styling.

## Tasks / Subtasks

- [ ] **Task 1: Create TriageCheckbox Component** (AC: #1, #2, #3)
- [ ] **Task 2: Update TaskRowView** (AC: #1, #2, #4)
- [ ] **Task 3: Implement State Change Handler** (AC: #1, #2)
- [ ] **Task 4: Add TaskService.updateTaskState()** (AC: #1, #2)
- [ ] **Task 5: Add Haptic Feedback** (AC: #3)
- [ ] **Task 6: Add Strikethrough Styling** (AC: #4)
- [ ] **Task 7: Write Unit Tests** (AC: #1, #2, #3, #4)
- [ ] **Task 8: Manual Testing & Validation** (AC: #1, #2, #3, #4)

## Dev Notes

### Architecture Requirements

**From `epics.md`:**
- Implements FR11-FR13: Three-state system (⬜→◧→◼)
- Implements FR16: Haptic feedback on state transitions
- Implements FR18: Strikethrough on completed tasks

### Technical Specifications

**TaskState Enum:**
```swift
enum TaskState: String {
    case notStarted = "⬜"
    case inProgress = "◧"
    case completed = "◼"
}
```

### References

- [Epic 3](docs/epics.md#story-33)
- [Story 3.1](docs/sprint-artifacts/3-1-manual-task-creation-display.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
